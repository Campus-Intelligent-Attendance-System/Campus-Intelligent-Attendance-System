import { LocalDatabase } from '../data/LocalDatabase';
import { AttendanceRecord, AttendanceSession, AttendanceStatus, CampusUser, CourseInfo, Role, SignInResult, StudentInfo } from '../model/AttendanceModels';
import { DeviceService } from '../services/DeviceService';
import { LocationService } from '../services/LocationService';
import { AttendanceService } from '../services/AttendanceService';
import { MetricTile } from '../components/MetricTile';
import { attendanceStatusColor, StatusPill } from '../components/StatusPill';

@Component
export struct AttendanceDetailPage {
  user: CampusUser = { id: 'student-001', name: '陈小宇', account: 'student01', password: '123456', role: Role.STUDENT, avatarColor: '#D35400', classId: 'class-001', deviceId: 'HW-MATE-60-001' };
  @Prop selectedCourseId: string = 'course-001';
  @Prop riskMode: boolean = false;
  onRiskModeChange: (value: boolean) => void = () => {};
  onRefresh: () => void = () => {};
  @State signMessage: string = '';
  @State localRiskMode: boolean = false;

  aboutToAppear() {
    this.localRiskMode = this.riskMode;
  }

  private course(): CourseInfo {
    const selected: CourseInfo | undefined = LocalDatabase.findCourse(this.selectedCourseId);
    if (selected) {
      return selected;
    }
    const courses: CourseInfo[] = LocalDatabase.listCourses();
    if (courses.length > 0) {
      return courses[0];
    }
    return {
      id: '',
      name: '暂无课程',
      classId: '',
      teacherId: '',
      room: '',
      weekday: '',
      startTime: '',
      endTime: '',
      fence: { name: '', latitude: 0, longitude: 0, radiusMeters: 0 }
    };
  }

  private records(): AttendanceRecord[] {
    const records: AttendanceRecord[] = LocalDatabase.getRecordsByCourse(this.course().id);
    if (this.user.role === Role.STUDENT) {
      return records.filter((item: AttendanceRecord) => item.studentId === this.user.id);
    }
    return records;
  }

  private studentName(studentId: string): string {
    const student: StudentInfo | undefined = LocalDatabase.findStudent(studentId);
    return student ? student.name : studentId;
  }

  private countByStatus(status: AttendanceStatus): number {
    return this.records().filter((item: AttendanceRecord) => item.status === status).length;
  }

  private canStudentSign(): boolean {
    return this.user.role === Role.STUDENT &&
      this.course().id.length > 0 &&
      this.user.classId === this.course().classId &&
      LocalDatabase.isAttendanceOpen(this.course().id);
  }

  private sessionText(): string {
    const session: AttendanceSession | undefined = LocalDatabase.getAttendanceSession(this.course().id);
    if (!session) {
      return '教师发布签到后才会显示签到入口';
    }
    return `${session.normalMinutes} 分钟内正常签到，${session.endMinutes} 分钟后签到记为缺勤`;
  }

  private signIn(): void {
    if (!this.canStudentSign()) {
      this.signMessage = '教师发布签到后才能签到';
      return;
    }
    try {
      const result: SignInResult = AttendanceService.checkAndSign({
        courseId: this.course().id,
        studentId: this.user.id,
        location: this.localRiskMode ? LocationService.getMockOutsideLocation() : LocationService.getMockCurrentLocation(),
        deviceId: this.localRiskMode ? DeviceService.getRiskDeviceId() : (this.user.deviceId ? this.user.deviceId : DeviceService.getCurrentDeviceId())
      });
      this.signMessage = `${result.status}：${result.message}`;
      this.onRefresh();
      console.info(`sign result ${result.message}`);
    } catch (error) {
      this.signMessage = `${error}`;
    }
  }

  build() {
    Column({ space: 16 }) {
      Column({ space: 12 }) {
        Column({ space: 4 }) {
          Text(this.user.role === Role.STUDENT ? '课程签到' : '考勤详情')
            .fontSize(22)
            .fontWeight(FontWeight.Bold)
            .fontColor('#101828')
          Text(`${this.course().name} · ${this.course().room} · ${this.course().fence.name}`)
            .fontSize(13)
            .fontColor('#667085')
            .maxLines(1)
          Text(this.sessionText())
            .fontSize(12)
            .fontColor(LocalDatabase.isAttendanceOpen(this.course().id) ? '#1E8A5A' : '#B7791F')
            .maxLines(1)
        }
        .alignItems(HorizontalAlign.Start)
        .width('100%')

        if (this.user.role === Role.STUDENT && this.canStudentSign()) {
          Row({ space: 8 }) {
            Text('异常模拟')
              .fontSize(12)
              .fontColor('#667085')
            Toggle({ type: ToggleType.Switch, isOn: this.localRiskMode })
              .selectedColor('#C53030')
              .onChange((value: boolean) => {
                this.localRiskMode = value;
                this.onRiskModeChange(value);
              })
            Button('立即签到')
              .height(38)
              .fontSize(13)
              .backgroundColor('#1E8A5A')
              .borderRadius(8)
              .onClick(() => this.signIn())
          }
          .width('100%')
        } else if (this.user.role === Role.STUDENT) {
          Text(this.user.classId === this.course().classId ? '教师发布签到后才会显示签到入口' : '你不属于该课程班级，不能签到')
            .fontSize(13)
            .fontColor('#B7791F')
            .padding(12)
            .width('100%')
            .backgroundColor('#FFF7E6')
            .borderRadius(8)
        }

        if (this.user.role === Role.STUDENT && this.signMessage.length > 0) {
          Text(this.signMessage)
            .fontSize(13)
            .fontColor(this.signMessage.startsWith('异常') ? '#C53030' : '#1E8A5A')
            .padding(12)
            .width('100%')
            .backgroundColor('#FFFFFF')
            .border({ width: 1, color: '#E4E7EC' })
            .borderRadius(8)
        }
      }
      .width('100%')

      Row({ space: 12 }) {
        MetricTile({ label: '正常签到', value: `${this.countByStatus(AttendanceStatus.PRESENT)}`, tone: '#1E8A5A' })
        MetricTile({ label: '迟到', value: `${this.countByStatus(AttendanceStatus.LATE)}`, tone: '#B7791F' })
        MetricTile({ label: '异常', value: `${this.countByStatus(AttendanceStatus.ABNORMAL)}`, tone: '#C53030' })
      }
      .width('100%')

      Row({ space: 12 }) {
        MetricTile({ label: '缺勤', value: `${this.countByStatus(AttendanceStatus.ABSENT)}`, tone: '#667085' })
        Blank()
        Blank()
      }
      .width('100%')

      if (this.user.role !== Role.STUDENT) {
        Column({ space: 10 }) {
          Column({ space: 4 }) {
            Text('签到流水')
              .fontSize(16)
              .fontWeight(FontWeight.Bold)
              .fontColor('#101828')
            Text('定位围栏 + 设备标识双重验证')
              .fontSize(12)
              .fontColor('#667085')
          }
          .alignItems(HorizontalAlign.Start)
          .width('100%')

          ForEach(this.records(), (record: AttendanceRecord) => {
            Column({ space: 8 }) {
              Row({ space: 8 }) {
                Text(this.studentName(record.studentId))
                  .fontSize(15)
                  .fontWeight(FontWeight.Bold)
                  .fontColor('#101828')
                  .layoutWeight(1)
                  .maxLines(1)
                StatusPill({ label: record.status, tone: attendanceStatusColor(record.status) })
                Text(record.time)
                  .fontSize(13)
                  .fontColor('#475467')
              }
              .width('100%')
              Text(record.reason)
                .fontSize(13)
                .fontColor('#667085')
                .maxLines(2)
                .width('100%')
              Text(record.deviceId)
                .fontSize(11)
                .fontColor('#98A2B3')
                .width('100%')
                .maxLines(1)
            }
            .padding(12)
            .width('100%')
            .backgroundColor(Color.White)
            .border({ width: 1, color: '#E4E7EC' })
            .borderRadius(8)
          }, (record: AttendanceRecord) => record.id)
        }
        .width('100%')
      }
    }
    .padding({ left: 18, right: 18, top: 18, bottom: 28 })
    .width('100%')
    .constraintSize({ minHeight: '100%' })
  }
}

