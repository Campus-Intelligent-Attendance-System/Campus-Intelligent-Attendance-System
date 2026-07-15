import { AttendanceRecord, AttendanceStatus, CampusUser, ClassInfo, CourseInfo, LeaveRequest, LeaveStatus, Role, StudentInfo } from '../model/AttendanceModels';

export const USERS: CampusUser[] = [
  { id: 'admin-001', name: '教务管理员', account: 'admin', password: '123456', role: Role.ADMIN, avatarColor: '#2D5BFF' },
  { id: 'teacher-001', name: '林老师', account: 'teacher01', password: '123456', role: Role.TEACHER, avatarColor: '#1E8A5A', teacherId: 'teacher-001' },
  { id: 'teacher-002', name: '王老师', account: 'teacher02', password: '123456', role: Role.TEACHER, avatarColor: '#0E7490', teacherId: 'teacher-002' },
  { id: 'teacher-003', name: '周老师', account: 'teacher03', password: '123456', role: Role.TEACHER, avatarColor: '#7C3AED', teacherId: 'teacher-003' },
  { id: 'teacher-004', name: '陈老师', account: 'teacher04', password: '123456', role: Role.TEACHER, avatarColor: '#B7791F', teacherId: 'teacher-004' },
  { id: 'teacher-005', name: '许老师', account: 'teacher05', password: '123456', role: Role.TEACHER, avatarColor: '#C2410C', teacherId: 'teacher-005' },
  { id: 'student-001', name: '陈小宇', account: 'student01', password: '123456', role: Role.STUDENT, avatarColor: '#D35400', classId: 'class-001', deviceId: 'HW-MATE-60-001' },
  { id: 'student-002', name: '赵晴', account: 'student02', password: '123456', role: Role.STUDENT, avatarColor: '#2563EB', classId: 'class-001', deviceId: 'HW-P60-002' },
  { id: 'student-003', name: '李然', account: 'student03', password: '123456', role: Role.STUDENT, avatarColor: '#16A34A', classId: 'class-001', deviceId: 'HW-NOVA-003' },
  { id: 'student-004', name: '吴迪', account: 'student04', password: '123456', role: Role.STUDENT, avatarColor: '#9333EA', classId: 'class-001', deviceId: 'HW-MATE-004' },
  { id: 'student-005', name: '何雨', account: 'student05', password: '123456', role: Role.STUDENT, avatarColor: '#BE123C', classId: 'class-001', deviceId: 'HW-PAD-005' },
  { id: 'student-006', name: '孙宁', account: 'student06', password: '123456', role: Role.STUDENT, avatarColor: '#0F766E', classId: 'class-002', deviceId: 'HW-MATE-006' },
  { id: 'student-007', name: '周一诺', account: 'student07', password: '123456', role: Role.STUDENT, avatarColor: '#CA8A04', classId: 'class-002', deviceId: 'HW-P60-007' },
  { id: 'student-008', name: '林可', account: 'student08', password: '123456', role: Role.STUDENT, avatarColor: '#4338CA', classId: 'class-002', deviceId: 'HW-NOVA-008' },
  { id: 'student-009', name: '马骏', account: 'student09', password: '123456', role: Role.STUDENT, avatarColor: '#15803D', classId: 'class-002', deviceId: 'HW-MATE-009' },
  { id: 'student-010', name: '唐悦', account: 'student10', password: '123456', role: Role.STUDENT, avatarColor: '#B91C1C', classId: 'class-002', deviceId: 'HW-PAD-010' },
  { id: 'student-011', name: '许澄', account: 'student11', password: '123456', role: Role.STUDENT, avatarColor: '#0369A1', classId: 'class-003', deviceId: 'HW-MATE-011' },
  { id: 'student-012', name: '郑楠', account: 'student12', password: '123456', role: Role.STUDENT, avatarColor: '#A21CAF', classId: 'class-003', deviceId: 'HW-P60-012' },
  { id: 'student-013', name: '高航', account: 'student13', password: '123456', role: Role.STUDENT, avatarColor: '#4D7C0F', classId: 'class-003', deviceId: 'HW-NOVA-013' },
  { id: 'student-014', name: '蒋诗雨', account: 'student14', password: '123456', role: Role.STUDENT, avatarColor: '#B45309', classId: 'class-003', deviceId: 'HW-MATE-014' },
  { id: 'student-015', name: '罗晨', account: 'student15', password: '123456', role: Role.STUDENT, avatarColor: '#475569', classId: 'class-003', deviceId: 'HW-PAD-015' }
];

export const CLASSES: ClassInfo[] = [
  { id: 'class-001', name: '软件工程 2301', major: '软件工程', grade: '2023', studentCount: 5, counselor: '周敏' },
  { id: 'class-002', name: '人工智能 2302', major: '人工智能', grade: '2023', studentCount: 5, counselor: '王珂' },
  { id: 'class-003', name: '物联网 2201', major: '物联网工程', grade: '2022', studentCount: 5, counselor: '李昂' }
];

export const COURSES: CourseInfo[] = [
  {
    id: 'course-001',
    name: '移动应用开发',
    classId: 'class-001',
    teacherId: 'teacher-001',
    room: '明德楼 A302',
    weekday: '周一',
    startTime: '08:30',
    endTime: '10:05',
    fence: { name: '明德楼教学区', latitude: 31.23046, longitude: 121.47370, radiusMeters: 180 }
  },
  {
    id: 'course-002',
    name: '本地数据实践',
    classId: 'class-001',
    teacherId: 'teacher-002',
    room: '实验楼 B406',
    weekday: '周三',
    startTime: '14:00',
    endTime: '15:35',
    fence: { name: '实验楼教学区', latitude: 31.23118, longitude: 121.47442, radiusMeters: 160 }
  },
  {
    id: 'course-003',
    name: '数据结构',
    classId: 'class-002',
    teacherId: 'teacher-003',
    room: '知新楼 C201',
    weekday: '周五',
    startTime: '10:20',
    endTime: '11:55',
    fence: { name: '知新楼教学区', latitude: 31.22986, longitude: 121.47298, radiusMeters: 150 }
  },
  {
    id: 'course-004',
    name: '人工智能导论',
    classId: 'class-002',
    teacherId: 'teacher-004',
    room: '启智楼 D305',
    weekday: '周二',
    startTime: '09:50',
    endTime: '11:25',
    fence: { name: '启智楼教学区', latitude: 31.23002, longitude: 121.47410, radiusMeters: 170 }
  },
  {
    id: 'course-005',
    name: '物联网安全',
    classId: 'class-003',
    teacherId: 'teacher-005',
    room: '格物楼 E210',
    weekday: '周四',
    startTime: '15:50',
    endTime: '17:25',
    fence: { name: '格物楼教学区', latitude: 31.22892, longitude: 121.47332, radiusMeters: 150 }
  },
  {
    id: 'course-006',
    name: '传感器原理',
    classId: 'class-003',
    teacherId: 'teacher-001',
    room: '实训中心 F108',
    weekday: '周五',
    startTime: '08:30',
    endTime: '10:05',
    fence: { name: '实训中心教学区', latitude: 31.22922, longitude: 121.47242, radiusMeters: 140 }
  },
  {
    id: 'course-007',
    name: '软件测试技术',
    classId: 'class-001',
    teacherId: 'teacher-003',
    room: '明德楼 A405',
    weekday: '周二',
    startTime: '15:50',
    endTime: '17:25',
    fence: { name: '明德楼教学区', latitude: 31.23046, longitude: 121.47370, radiusMeters: 180 }
  },
  {
    id: 'course-008',
    name: '机器学习基础',
    classId: 'class-002',
    teacherId: 'teacher-002',
    room: '启智楼 D501',
    weekday: '周四',
    startTime: '08:30',
    endTime: '10:05',
    fence: { name: '启智楼教学区', latitude: 31.23002, longitude: 121.47410, radiusMeters: 170 }
  },
  {
    id: 'course-009',
    name: '嵌入式系统',
    classId: 'class-003',
    teacherId: 'teacher-004',
    room: '实训中心 F302',
    weekday: '周三',
    startTime: '10:20',
    endTime: '11:55',
    fence: { name: '实训中心教学区', latitude: 31.22922, longitude: 121.47242, radiusMeters: 140 }
  }
];

export const STUDENTS: StudentInfo[] = [
  { id: 'student-001', name: '陈小宇', classId: 'class-001', deviceId: 'HW-MATE-60-001', phone: '13800010001' },
  { id: 'student-002', name: '赵晴', classId: 'class-001', deviceId: 'HW-P60-002', phone: '13800010002' },
  { id: 'student-003', name: '李然', classId: 'class-001', deviceId: 'HW-NOVA-003', phone: '13800010003' },
  { id: 'student-004', name: '吴迪', classId: 'class-001', deviceId: 'HW-MATE-004', phone: '13800010004' },
  { id: 'student-005', name: '何雨', classId: 'class-001', deviceId: 'HW-PAD-005', phone: '13800010005' },
  { id: 'student-006', name: '孙宁', classId: 'class-002', deviceId: 'HW-MATE-006', phone: '13800010006' },
  { id: 'student-007', name: '周一诺', classId: 'class-002', deviceId: 'HW-P60-007', phone: '13800010007' },
  { id: 'student-008', name: '林可', classId: 'class-002', deviceId: 'HW-NOVA-008', phone: '13800010008' },
  { id: 'student-009', name: '马骏', classId: 'class-002', deviceId: 'HW-MATE-009', phone: '13800010009' },
  { id: 'student-010', name: '唐悦', classId: 'class-002', deviceId: 'HW-PAD-010', phone: '13800010010' },
  { id: 'student-011', name: '许澄', classId: 'class-003', deviceId: 'HW-MATE-011', phone: '13800010011' },
  { id: 'student-012', name: '郑楠', classId: 'class-003', deviceId: 'HW-P60-012', phone: '13800010012' },
  { id: 'student-013', name: '高航', classId: 'class-003', deviceId: 'HW-NOVA-013', phone: '13800010013' },
  { id: 'student-014', name: '蒋诗雨', classId: 'class-003', deviceId: 'HW-MATE-014', phone: '13800010014' },
  { id: 'student-015', name: '罗晨', classId: 'class-003', deviceId: 'HW-PAD-015', phone: '13800010015' }
];

export const ATTENDANCE_RECORDS: AttendanceRecord[] = [
  { id: 'att-001', courseId: 'course-001', studentId: 'student-001', time: '08:25', status: AttendanceStatus.PRESENT, location: { latitude: 31.23051, longitude: 121.47380 }, deviceId: 'HW-MATE-60-001', reason: '定位与设备均通过' },
  { id: 'att-002', courseId: 'course-001', studentId: 'student-002', time: '08:44', status: AttendanceStatus.LATE, location: { latitude: 31.23055, longitude: 121.47375 }, deviceId: 'HW-P60-002', reason: '超过签到开始时间 10 分钟' },
  { id: 'att-003', courseId: 'course-001', studentId: 'student-003', time: '08:31', status: AttendanceStatus.ABNORMAL, location: { latitude: 31.23620, longitude: 121.48140 }, deviceId: 'UNKNOWN-DEVICE', reason: '超出定位围栏且设备不匹配' },
  { id: 'att-004', courseId: 'course-001', studentId: 'student-004', time: '07:40', status: AttendanceStatus.LEAVE, location: { latitude: 31.23046, longitude: 121.47370 }, deviceId: 'HW-MATE-004', reason: '已通过请假申请' },
  { id: 'att-005', courseId: 'course-002', studentId: 'student-001', time: '13:55', status: AttendanceStatus.PRESENT, location: { latitude: 31.23120, longitude: 121.47438 }, deviceId: 'HW-MATE-60-001', reason: '定位与设备均通过' },
  { id: 'att-006', courseId: 'course-002', studentId: 'student-005', time: '14:18', status: AttendanceStatus.LATE, location: { latitude: 31.23116, longitude: 121.47444 }, deviceId: 'HW-PAD-005', reason: '超过签到开始时间 10 分钟' },
  { id: 'att-007', courseId: 'course-003', studentId: 'student-006', time: '10:18', status: AttendanceStatus.PRESENT, location: { latitude: 31.22992, longitude: 121.47301 }, deviceId: 'HW-MATE-006', reason: '定位与设备均通过' },
  { id: 'att-008', courseId: 'course-003', studentId: 'student-007', time: '10:21', status: AttendanceStatus.PRESENT, location: { latitude: 31.22990, longitude: 121.47297 }, deviceId: 'HW-P60-007', reason: '定位与设备均通过' },
  { id: 'att-009', courseId: 'course-003', studentId: 'student-008', time: '10:39', status: AttendanceStatus.LATE, location: { latitude: 31.22986, longitude: 121.47298 }, deviceId: 'HW-NOVA-008', reason: '迟到签到' },
  { id: 'att-010', courseId: 'course-004', studentId: 'student-009', time: '09:42', status: AttendanceStatus.PRESENT, location: { latitude: 31.23002, longitude: 121.47410 }, deviceId: 'HW-MATE-009', reason: '定位与设备均通过' },
  { id: 'att-011', courseId: 'course-004', studentId: 'student-010', time: '09:48', status: AttendanceStatus.PRESENT, location: { latitude: 31.23004, longitude: 121.47412 }, deviceId: 'HW-PAD-010', reason: '定位与设备均通过' },
  { id: 'att-012', courseId: 'course-004', studentId: 'student-006', time: '09:53', status: AttendanceStatus.ABNORMAL, location: { latitude: 31.23620, longitude: 121.48140 }, deviceId: 'UNKNOWN-DEVICE', reason: '设备标识不匹配' },
  { id: 'att-013', courseId: 'course-005', studentId: 'student-011', time: '15:43', status: AttendanceStatus.PRESENT, location: { latitude: 31.22894, longitude: 121.47334 }, deviceId: 'HW-MATE-011', reason: '定位与设备均通过' },
  { id: 'att-014', courseId: 'course-005', studentId: 'student-012', time: '15:45', status: AttendanceStatus.PRESENT, location: { latitude: 31.22892, longitude: 121.47332 }, deviceId: 'HW-P60-012', reason: '定位与设备均通过' },
  { id: 'att-015', courseId: 'course-005', studentId: 'student-013', time: '15:58', status: AttendanceStatus.LATE, location: { latitude: 31.22890, longitude: 121.47330 }, deviceId: 'HW-NOVA-013', reason: '超过签到开始时间 8 分钟' },
  { id: 'att-016', courseId: 'course-006', studentId: 'student-014', time: '08:20', status: AttendanceStatus.PRESENT, location: { latitude: 31.22920, longitude: 121.47240 }, deviceId: 'HW-MATE-014', reason: '定位与设备均通过' },
  { id: 'att-017', courseId: 'course-006', studentId: 'student-015', time: '08:28', status: AttendanceStatus.PRESENT, location: { latitude: 31.22922, longitude: 121.47242 }, deviceId: 'HW-PAD-015', reason: '定位与设备均通过' },
  { id: 'att-018', courseId: 'course-006', studentId: 'student-011', time: '08:50', status: AttendanceStatus.ABNORMAL, location: { latitude: 31.23800, longitude: 121.48020 }, deviceId: 'HW-MATE-011', reason: '不在课程签到范围内' },
  { id: 'att-019', courseId: 'course-007', studentId: 'student-001', time: '15:42', status: AttendanceStatus.PRESENT, location: { latitude: 31.23050, longitude: 121.47368 }, deviceId: 'HW-MATE-60-001', reason: '定位与设备均通过' },
  { id: 'att-020', courseId: 'course-007', studentId: 'student-002', time: '15:46', status: AttendanceStatus.PRESENT, location: { latitude: 31.23048, longitude: 121.47374 }, deviceId: 'HW-P60-002', reason: '定位与设备均通过' },
  { id: 'att-021', courseId: 'course-007', studentId: 'student-003', time: '16:08', status: AttendanceStatus.LATE, location: { latitude: 31.23040, longitude: 121.47366 }, deviceId: 'HW-NOVA-003', reason: '迟到签到' },
  { id: 'att-022', courseId: 'course-007', studentId: 'student-005', time: '15:51', status: AttendanceStatus.ABNORMAL, location: { latitude: 31.23730, longitude: 121.48210 }, deviceId: 'UNKNOWN-DEVICE', reason: '超出定位围栏且设备不匹配' },
  { id: 'att-023', courseId: 'course-008', studentId: 'student-006', time: '08:21', status: AttendanceStatus.PRESENT, location: { latitude: 31.23003, longitude: 121.47411 }, deviceId: 'HW-MATE-006', reason: '定位与设备均通过' },
  { id: 'att-024', courseId: 'course-008', studentId: 'student-007', time: '08:29', status: AttendanceStatus.PRESENT, location: { latitude: 31.23001, longitude: 121.47412 }, deviceId: 'HW-P60-007', reason: '定位与设备均通过' },
  { id: 'att-025', courseId: 'course-008', studentId: 'student-008', time: '08:41', status: AttendanceStatus.LATE, location: { latitude: 31.23002, longitude: 121.47410 }, deviceId: 'HW-NOVA-008', reason: '超过签到开始时间 10 分钟' },
  { id: 'att-026', courseId: 'course-008', studentId: 'student-009', time: '08:25', status: AttendanceStatus.LEAVE, location: { latitude: 31.23002, longitude: 121.47410 }, deviceId: 'HW-MATE-009', reason: '已通过请假申请' },
  { id: 'att-027', courseId: 'course-009', studentId: 'student-011', time: '10:12', status: AttendanceStatus.PRESENT, location: { latitude: 31.22922, longitude: 121.47243 }, deviceId: 'HW-MATE-011', reason: '定位与设备均通过' },
  { id: 'att-028', courseId: 'course-009', studentId: 'student-012', time: '10:18', status: AttendanceStatus.PRESENT, location: { latitude: 31.22923, longitude: 121.47241 }, deviceId: 'HW-P60-012', reason: '定位与设备均通过' },
  { id: 'att-029', courseId: 'course-009', studentId: 'student-013', time: '10:22', status: AttendanceStatus.PRESENT, location: { latitude: 31.22921, longitude: 121.47240 }, deviceId: 'HW-NOVA-013', reason: '定位与设备均通过' },
  { id: 'att-030', courseId: 'course-009', studentId: 'student-015', time: '10:48', status: AttendanceStatus.ABNORMAL, location: { latitude: 31.23610, longitude: 121.47980 }, deviceId: 'UNKNOWN-DEVICE', reason: '设备标识不匹配' }
];

export const LEAVE_REQUESTS: LeaveRequest[] = [
  { id: 'leave-001', studentId: 'student-004', courseId: 'course-001', reason: '校医院复诊，已上传诊疗凭证', status: LeaveStatus.APPROVED, applyTime: '07:40', approveTime: '08:02', approver: '林老师', comment: '病历已核验' },
  { id: 'leave-002', studentId: 'student-005', courseId: 'course-001', reason: '参加学院志愿服务，需要请假', status: LeaveStatus.PENDING, applyTime: '08:05' },
  { id: 'leave-003', studentId: 'student-003', courseId: 'course-002', reason: '课程冲突参加竞赛培训', status: LeaveStatus.PENDING, applyTime: '13:20' },
  { id: 'leave-004', studentId: 'student-008', courseId: 'course-003', reason: '学院创新创业比赛路演', status: LeaveStatus.APPROVED, applyTime: '昨天 18:20', approveTime: '昨天 20:15', approver: '周老师', comment: '比赛名单已核验' },
  { id: 'leave-005', studentId: 'student-010', courseId: 'course-004', reason: '家中急事，需要线上补课', status: LeaveStatus.PENDING, applyTime: '09:12' },
  { id: 'leave-006', studentId: 'student-012', courseId: 'course-005', reason: '实验室设备调试延误', status: LeaveStatus.REJECTED, applyTime: '15:02', approveTime: '15:18', approver: '许老师', comment: '材料不足' },
  { id: 'leave-007', studentId: 'student-013', courseId: 'course-005', reason: '学院会议工作人员', status: LeaveStatus.PENDING, applyTime: '15:10' },
  { id: 'leave-008', studentId: 'student-014', courseId: 'course-006', reason: '校队训练请假', status: LeaveStatus.PENDING, applyTime: '07:55' },
  { id: 'leave-009', studentId: 'student-015', courseId: 'course-006', reason: '社团赛事外出', status: LeaveStatus.APPROVED, applyTime: '昨天 19:30', approveTime: '昨天 21:10', approver: '林老师', comment: '辅导员确认' },
  { id: 'leave-010', studentId: 'student-004', courseId: 'course-007', reason: '软件竞赛封闭训练', status: LeaveStatus.PENDING, applyTime: '15:05' },
  { id: 'leave-011', studentId: 'student-009', courseId: 'course-008', reason: '校医院检查，已提交预约单', status: LeaveStatus.APPROVED, applyTime: '08:00', approveTime: '08:12', approver: '王老师', comment: '预约单已核对' },
  { id: 'leave-012', studentId: 'student-010', courseId: 'course-008', reason: '家庭事务需要临时离校', status: LeaveStatus.PENDING, applyTime: '08:18' },
  { id: 'leave-013', studentId: 'student-014', courseId: 'course-009', reason: '学院会议签到志愿者', status: LeaveStatus.PENDING, applyTime: '09:50' }
];
