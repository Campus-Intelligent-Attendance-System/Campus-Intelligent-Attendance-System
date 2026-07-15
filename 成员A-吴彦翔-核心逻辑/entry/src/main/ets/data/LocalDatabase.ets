import { ATTENDANCE_RECORDS, CLASSES, COURSES, LEAVE_REQUESTS, STUDENTS, USERS } from './SeedData';
import { AttendanceRecord, AttendanceSession, CampusUser, ClassInfo, CourseInfo, LeaveRequest, LeaveStatus, StudentInfo } from '../model/AttendanceModels';

interface LeavePatch {
  status?: LeaveStatus;
  approveTime?: string;
  approver?: string;
  comment?: string;
}

export class LocalDatabase {
  private static users: CampusUser[] = USERS;
  private static classes: ClassInfo[] = CLASSES;
  private static courses: CourseInfo[] = COURSES;
  private static students: StudentInfo[] = STUDENTS;
  private static records: AttendanceRecord[] = ATTENDANCE_RECORDS;
  private static leaves: LeaveRequest[] = LEAVE_REQUESTS;
  private static attendanceSessions: AttendanceSession[] = [];

  static listUsers(): CampusUser[] {
    return LocalDatabase.users;
  }

  static login(account: string, password: string): CampusUser | undefined {
    return LocalDatabase.users.find((item: CampusUser) => item.account === account && item.password === password);
  }

  static listClasses(): ClassInfo[] {
    return LocalDatabase.classes;
  }

  static listCourses(): CourseInfo[] {
    return LocalDatabase.courses;
  }

  static listStudents(): StudentInfo[] {
    return LocalDatabase.students;
  }

  static listRecords(): AttendanceRecord[] {
    return LocalDatabase.records;
  }

  static listLeaves(): LeaveRequest[] {
    return LocalDatabase.leaves;
  }

  static findStudent(studentId: string): StudentInfo | undefined {
    return LocalDatabase.students.find((item: StudentInfo) => item.id === studentId);
  }

  static findCourse(courseId: string): CourseInfo | undefined {
    return LocalDatabase.courses.find((item: CourseInfo) => item.id === courseId);
  }

  static addCourse(course: CourseInfo): void {
    LocalDatabase.courses.unshift(course);
  }

  static deleteCourse(courseId: string): void {
    LocalDatabase.courses = LocalDatabase.courses.filter((item: CourseInfo) => item.id !== courseId);
    LocalDatabase.records = LocalDatabase.records.filter((item: AttendanceRecord) => item.courseId !== courseId);
    LocalDatabase.leaves = LocalDatabase.leaves.filter((item: LeaveRequest) => item.courseId !== courseId);
    LocalDatabase.attendanceSessions = LocalDatabase.attendanceSessions.filter((item: AttendanceSession) => item.courseId !== courseId);
  }

  static openAttendance(courseId: string, teacherId: string, normalMinutes: number, endMinutes: number): AttendanceSession {
    const session: AttendanceSession = {
      courseId: courseId,
      teacherId: teacherId,
      openedAt: new Date().getTime(),
      normalMinutes: normalMinutes,
      endMinutes: endMinutes
    };
    const index: number = LocalDatabase.attendanceSessions.findIndex((item: AttendanceSession) => item.courseId === courseId);
    if (index >= 0) {
      LocalDatabase.attendanceSessions.splice(index, 1, session);
    } else {
      LocalDatabase.attendanceSessions.push(session);
    }
    return session;
  }

  static isAttendanceOpen(courseId: string): boolean {
    return LocalDatabase.getAttendanceSession(courseId) !== undefined;
  }

  static getAttendanceSession(courseId: string): AttendanceSession | undefined {
    return LocalDatabase.attendanceSessions.find((item: AttendanceSession) => item.courseId === courseId);
  }

  static getCoursesByTeacher(teacherId: string): CourseInfo[] {
    return LocalDatabase.courses.filter((item: CourseInfo) => item.teacherId === teacherId);
  }

  static getCoursesByClass(classId: string): CourseInfo[] {
    return LocalDatabase.courses.filter((item: CourseInfo) => item.classId === classId);
  }

  static getStudentsByClass(classId: string): StudentInfo[] {
    return LocalDatabase.students.filter((item: StudentInfo) => item.classId === classId);
  }

  static getRecordsByCourse(courseId: string): AttendanceRecord[] {
    return LocalDatabase.records.filter((item: AttendanceRecord) => item.courseId === courseId);
  }

  static getRecordsByStudent(studentId: string): AttendanceRecord[] {
    return LocalDatabase.records.filter((item: AttendanceRecord) => item.studentId === studentId);
  }

  static getLeavesByCourse(courseId: string): LeaveRequest[] {
    return LocalDatabase.leaves.filter((item: LeaveRequest) => item.courseId === courseId);
  }

  static addRecord(record: AttendanceRecord): void {
    let existedIndex: number = LocalDatabase.records.findIndex((item: AttendanceRecord) => item.courseId === record.courseId && item.studentId === record.studentId);
    if (existedIndex >= 0) {
      LocalDatabase.records.splice(existedIndex, 1, record);
    } else {
      LocalDatabase.records.unshift(record);
    }
  }

  static addLeave(leave: LeaveRequest): void {
    LocalDatabase.leaves.unshift(leave);
  }

  static updateLeave(leaveId: string, patch: LeavePatch): LeaveRequest | undefined {
    let index: number = LocalDatabase.leaves.findIndex((item: LeaveRequest) => item.id === leaveId);
    if (index < 0) {
      return undefined;
    }
    const current: LeaveRequest = LocalDatabase.leaves[index];
    const next: LeaveRequest = {
      id: current.id,
      studentId: current.studentId,
      courseId: current.courseId,
      reason: current.reason,
      status: patch.status ? patch.status : current.status,
      applyTime: current.applyTime,
      approveTime: patch.approveTime ? patch.approveTime : current.approveTime,
      approver: patch.approver ? patch.approver : current.approver,
      comment: patch.comment ? patch.comment : current.comment
    };
    LocalDatabase.leaves[index] = next;
    return LocalDatabase.leaves[index];
  }
}

