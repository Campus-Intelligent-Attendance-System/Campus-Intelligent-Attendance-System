import { LocalDatabase } from '../data/LocalDatabase';
import { AttendanceRecord, AttendanceSession, AttendanceStatus, CourseInfo, SignInPayload, SignInResult, StudentInfo } from '../model/AttendanceModels';
import { DeviceService } from './DeviceService';
import { LocationService } from './LocationService';
import { NotificationService } from './NotificationService';

export class AttendanceService {
  static checkAndSign(payload: SignInPayload): SignInResult {
    const course: CourseInfo | undefined = LocalDatabase.findCourse(payload.courseId);
    const student: StudentInfo | undefined = LocalDatabase.findStudent(payload.studentId);
    if (!course || !student) {
      throw new Error('课程或学生不存在');
    }
    const session: AttendanceSession | undefined = LocalDatabase.getAttendanceSession(payload.courseId);
    if (!session) {
      throw new Error('该课程尚未发布签到');
    }
    if (student.classId !== course.classId) {
      throw new Error('当前学生不属于该课程班级');
    }

    const distance: number = LocationService.distanceMeters(payload.location, {
      latitude: course.fence.latitude,
      longitude: course.fence.longitude
    });
    const inFence: boolean = distance <= course.fence.radiusMeters;
    const deviceMatched: boolean = DeviceService.matchDevice(student.deviceId, payload.deviceId);
    const elapsedMinutes: number = Math.floor((new Date().getTime() - session.openedAt) / 60000);
    let status: AttendanceStatus = AttendanceStatus.PRESENT;
    let message: string = `签到成功，发布时间后 ${elapsedMinutes} 分钟内完成`;

    if (elapsedMinutes > session.endMinutes) {
      status = AttendanceStatus.ABSENT;
      message = `已超过 ${session.endMinutes} 分钟签到结束时间，记为缺勤`;
    } else if (!inFence || !deviceMatched) {
      status = AttendanceStatus.ABNORMAL;
      message = !inFence && !deviceMatched ? '异常签到：超出定位围栏且设备不匹配' : (!inFence ? '异常签到：不在课程签到范围内' : '异常签到：设备标识不匹配');
      NotificationService.push('异常考勤预警', `${student.name} ${message}`);
    } else if (elapsedMinutes > session.normalMinutes) {
      status = AttendanceStatus.LATE;
      message = `超过 ${session.normalMinutes} 分钟正常签到时限，记为迟到`;
    }

    const record: AttendanceRecord = {
      id: `att-${new Date().getTime()}`,
      courseId: payload.courseId,
      studentId: payload.studentId,
      time: AttendanceService.nowTime(),
      status: status,
      location: payload.location,
      deviceId: payload.deviceId,
      reason: message
    };
    LocalDatabase.addRecord(record);
    NotificationService.push('考勤结果', message);

    return {
      success: status !== AttendanceStatus.ABNORMAL && status !== AttendanceStatus.ABSENT,
      status: status,
      message: message,
      distanceMeters: distance,
      deviceMatched: deviceMatched,
      record: record
    };
  }

  static openAttendance(courseId: string, teacherId: string, normalMinutes: number, endMinutes: number): boolean {
    const course: CourseInfo | undefined = LocalDatabase.findCourse(courseId);
    if (!course || course.teacherId !== teacherId) {
      NotificationService.push('发布失败', '只能发布本人授课课程的签到');
      return false;
    }
    const safeNormalMinutes: number = Math.max(1, normalMinutes);
    const safeEndMinutes: number = Math.max(safeNormalMinutes + 1, endMinutes);
    LocalDatabase.openAttendance(courseId, teacherId, safeNormalMinutes, safeEndMinutes);
    NotificationService.push('考勤开始提醒', `${course.name} 已开放签到，${safeNormalMinutes} 分钟内正常，${safeEndMinutes} 分钟后结束`);
    return true;
  }

  private static nowTime(): string {
    const now: Date = new Date();
    const hour: string = now.getHours().toString().padStart(2, '0');
    const minute: string = now.getMinutes().toString().padStart(2, '0');
    return `${hour}:${minute}`;
  }
}

