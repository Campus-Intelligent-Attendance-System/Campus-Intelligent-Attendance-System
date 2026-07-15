export enum Role {
  ADMIN = '管理员',
  TEACHER = '教师',
  STUDENT = '学生'
}

export enum AttendanceStatus {
  PRESENT = '已签到',
  LATE = '迟到',
  ABSENT = '缺勤',
  LEAVE = '请假',
  ABNORMAL = '异常'
}

export enum LeaveStatus {
  PENDING = '待审批',
  APPROVED = '已通过',
  REJECTED = '已驳回'
}

export interface CampusUser {
  id: string;
  name: string;
  account: string;
  password: string;
  role: Role;
  avatarColor: string;
  classId?: string;
  teacherId?: string;
  deviceId?: string;
}

export interface ClassInfo {
  id: string;
  name: string;
  major: string;
  grade: string;
  studentCount: number;
  counselor: string;
}

export interface CourseInfo {
  id: string;
  name: string;
  classId: string;
  teacherId: string;
  room: string;
  weekday: string;
  startTime: string;
  endTime: string;
  fence: GeoFence;
}

export interface StudentInfo {
  id: string;
  name: string;
  classId: string;
  deviceId: string;
  phone: string;
}

export interface GeoFence {
  name: string;
  latitude: number;
  longitude: number;
  radiusMeters: number;
}

export interface LocationPoint {
  latitude: number;
  longitude: number;
}

export interface AttendanceRecord {
  id: string;
  courseId: string;
  studentId: string;
  time: string;
  status: AttendanceStatus;
  location: LocationPoint;
  deviceId: string;
  reason: string;
}

export interface AttendanceSession {
  courseId: string;
  teacherId: string;
  openedAt: number;
  normalMinutes: number;
  endMinutes: number;
}

export interface LeaveRequest {
  id: string;
  studentId: string;
  courseId: string;
  reason: string;
  status: LeaveStatus;
  applyTime: string;
  approveTime?: string;
  approver?: string;
  comment?: string;
}

export interface SignInPayload {
  courseId: string;
  studentId: string;
  location: LocationPoint;
  deviceId: string;
}

export interface SignInResult {
  success: boolean;
  status: AttendanceStatus;
  message: string;
  distanceMeters: number;
  deviceMatched: boolean;
  record: AttendanceRecord;
}

export interface ClassReport {
  classId: string;
  courseId: string;
  present: number;
  late: number;
  leave: number;
  abnormal: number;
  absent: number;
  attendanceRate: number;
}

export interface TrendPoint {
  label: string;
  value: number;
}

export interface NavItem {
  key: string;
  label: string;
  icon: string;
  roles: Role[];
}

