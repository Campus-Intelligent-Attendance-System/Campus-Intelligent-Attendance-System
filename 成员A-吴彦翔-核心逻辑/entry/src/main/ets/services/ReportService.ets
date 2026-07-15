import { LocalDatabase } from '../data/LocalDatabase';
import { AttendanceRecord, AttendanceStatus, ClassReport, CourseInfo, LeaveRequest, LeaveStatus, StudentInfo, TrendPoint } from '../model/AttendanceModels';

export class ReportService {
  static buildClassReport(courseId: string): ClassReport {
    const course: CourseInfo | undefined = LocalDatabase.findCourse(courseId);
    if (!course) {
      return { classId: '', courseId: courseId, present: 0, late: 0, leave: 0, abnormal: 0, absent: 0, attendanceRate: 0 };
    }
    const students: StudentInfo[] = LocalDatabase.getStudentsByClass(course.classId);
    const records: AttendanceRecord[] = LocalDatabase.getRecordsByCourse(courseId);
    const present: number = records.filter((item: AttendanceRecord) => item.status === AttendanceStatus.PRESENT).length;
    const late: number = records.filter((item: AttendanceRecord) => item.status === AttendanceStatus.LATE).length;
    const leaveRecords: AttendanceRecord[] = records.filter((item: AttendanceRecord) => item.status === AttendanceStatus.LEAVE);
    const approvedLeaves: LeaveRequest[] = LocalDatabase.getLeavesByCourse(courseId).filter((item: LeaveRequest) => {
      return item.status === LeaveStatus.APPROVED && !leaveRecords.some((record: AttendanceRecord) => record.studentId === item.studentId);
    });
    const leave: number = leaveRecords.length + approvedLeaves.length;
    const abnormal: number = records.filter((item: AttendanceRecord) => item.status === AttendanceStatus.ABNORMAL).length;
    const explicitAbsent: number = records.filter((item: AttendanceRecord) => item.status === AttendanceStatus.ABSENT).length;
    const absent: number = explicitAbsent + Math.max(0, students.length - present - late - leave - abnormal - explicitAbsent);
    const attendanceRate: number = students.length === 0 ? 0 : Math.round((present + late + leave) * 100 / students.length);
    return { classId: course.classId, courseId: courseId, present: present, late: late, leave: leave, abnormal: abnormal, absent: absent, attendanceRate: attendanceRate };
  }

  static buildStudentTrend(studentId: string): TrendPoint[] {
    const records: AttendanceRecord[] = LocalDatabase.getRecordsByStudent(studentId);
    const labels: string[] = ['第1周', '第2周', '第3周', '第4周', '本周'];
    return labels.map((label: string, index: number) => {
      let base: number = 82 + index * 3;
      if (records.some((item: AttendanceRecord) => item.status === AttendanceStatus.ABNORMAL)) {
        base -= 8;
      }
      if (records.some((item: AttendanceRecord) => item.status === AttendanceStatus.LATE)) {
        base -= 4;
      }
      const point: TrendPoint = { label: label, value: Math.min(98, Math.max(60, base)) };
      return point;
    });
  }
}

