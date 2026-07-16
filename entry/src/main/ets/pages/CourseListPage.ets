import { LocalDatabase } from '../data/LocalDatabase';
import { AttendanceSession, CampusUser, CourseInfo, Role } from '../model/AttendanceModels';
import { AttendanceService } from '../services/AttendanceService';
import { CourseCard } from '../components/CourseCard';

@Component
export struct CourseListPage {
  user: CampusUser = { id: '', name: '', account: '', password: '123456', role: Role.STUDENT, avatarColor: '#2D5BFF' };
  @Prop selectedCourseId: string = 'course-001';
  onSelect: (courseId: string) => void = () => {};
  onRefresh: () => void = () => {};
  @State activeCourseId: string = '';
  @State publishMessage: string = '';
  @State normalMinutes: number = 5;
  @State endMinutes: number = 30;

  aboutToAppear() {
    this.activeCourseId = this.selectedCourseId;
  }

  private currentCourseId(): string {
    return this.activeCourseId.length > 0 ? this.activeCourseId : this.selectedCourseId;
  }

  private courses(): CourseInfo[] {
    if (this.user.role === Role.TEACHER && this.user.teacherId) {
      return LocalDatabase.getCoursesByTeacher(this.user.teacherId);
    }
    if (this.user.role === Role.STUDENT && this.user.classId) {
      return LocalDatabase.getCoursesByClass(this.user.classId);
    }
    return LocalDatabase.listCourses();
  }

  private isCurrentCourseOpen(): boolean {
    return LocalDatabase.isAttendanceOpen(this.currentCourseId());
  }

  private currentSession(): AttendanceSession | undefined {
    return LocalDatabase.getAttendanceSession(this.currentCourseId());
  }

  private currentSessionText(): string {
    const session: AttendanceSession | undefined = this.currentSession();
    if (!session) {
      return '';
    }
    return `当前课程：${session.normalMinutes} 分钟内正常，${session.endMinutes} 分钟后缺勤`;
  }

  private syncSessionToSlider(courseId: string): void {
    const session: AttendanceSession | undefined = LocalDatabase.getAttendanceSession(courseId);
    if (session) {
      this.normalMinutes = session.normalMinutes;
      this.endMinutes = session.endMinutes;
    }
  }

  private setNormalMinutes(value: number): void {
    this.normalMinutes = Math.round(value);
    if (this.endMinutes <= this.normalMinutes) {
      this.endMinutes = this.normalMinutes + 5;
    }
  }

  private setEndMinutes(value: number): void {
    const next: number = Math.round(value);
    this.endMinutes = Math.max(this.normalMinutes + 1, next);
  }

  private publishAttendance(): void {
    const teacherId: string = this.user.teacherId ? this.user.teacherId : '';
    const success: boolean = AttendanceService.openAttendance(this.currentCourseId(), teacherId, this.normalMinutes, this.endMinutes);
    this.publishMessage = success ? `已发布签到：${this.normalMinutes} 分钟内正常，${this.endMinutes} 分钟后结束` : '只能发布本人授课课程的签到';
    this.onRefresh();
  }

  build() {
    Column({ space: 14 }) {
      Row() {
        Column({ space: 4 }) {
          Text('课程列表')
            .fontSize(22)
            .fontWeight(FontWeight.Bold)
            .fontColor('#101828')
          Text(this.user.role === Role.STUDENT ? '选择课程后可切换到签到、请假或统计' : (this.user.role === Role.TEACHER ? '选择课程后手动切换考勤、审批和报表' : '选择课程后手动切换报表查看统计'))
            .fontSize(13)
            .fontColor('#667085')
        }
        .layoutWeight(1)
        .alignItems(HorizontalAlign.Start)

        if (this.user.role === Role.TEACHER) {
          Button(this.isCurrentCourseOpen() ? '更新签到' : '发布签到')
            .height(38)
            .fontSize(13)
            .backgroundColor(this.isCurrentCourseOpen() ? '#1E8A5A' : '#2D5BFF')
            .borderRadius(8)
            .onClick(() => this.publishAttendance())
        }
      }
      .width('100%')

      if (this.publishMessage.length > 0) {
        Text(this.publishMessage)
          .fontSize(12)
          .fontColor(this.isCurrentCourseOpen() ? '#1E8A5A' : '#C53030')
          .width('100%')
      }

      if (this.user.role === Role.TEACHER) {
        Column({ space: 10 }) {
          Text('签到时间规则')
            .fontSize(13)
            .fontWeight(FontWeight.Bold)
            .fontColor('#101828')
            .width('100%')

          Column({ space: 6 }) {
            Row() {
              Text('正常签到时限')
                .fontSize(12)
                .fontColor('#667085')
                .layoutWeight(1)
              Text(`${this.normalMinutes} 分钟`)
                .fontSize(12)
                .fontWeight(FontWeight.Bold)
                .fontColor('#2D5BFF')
            }
            .width('100%')
            Slider({ value: this.normalMinutes, min: 1, max: 15, step: 1 })
              .selectedColor('#2D5BFF')
              .trackColor('#EAF0FF')
              .blockColor('#FFFFFF')
              .onChange((value: number, _mode: SliderChangeMode) => {
                this.setNormalMinutes(value);
              })
          }
          .width('100%')

          Column({ space: 6 }) {
            Row() {
              Text('签到结束时间')
                .fontSize(12)
                .fontColor('#667085')
                .layoutWeight(1)
              Text(`${this.endMinutes} 分钟`)
                .fontSize(12)
                .fontWeight(FontWeight.Bold)
                .fontColor('#2D5BFF')
            }
            .width('100%')
            Slider({ value: this.endMinutes, min: 10, max: 120, step: 5 })
              .selectedColor('#2D5BFF')
              .trackColor('#EAF0FF')
              .blockColor('#FFFFFF')
              .onChange((value: number, _mode: SliderChangeMode) => {
                this.setEndMinutes(value);
              })
          }
          .width('100%')

          Text(`${this.normalMinutes} 分钟内签到为正常，${this.endMinutes} 分钟后签到记为缺勤`)
            .fontSize(12)
            .fontColor('#475467')
            .width('100%')

          if (this.currentSessionText().length > 0) {
            Text(this.currentSessionText())
              .fontSize(12)
              .fontColor('#667085')
              .width('100%')
          }
        }
        .padding(12)
        .backgroundColor(Color.White)
        .border({ width: 1, color: '#E4E7EC' })
        .borderRadius(8)
        .width('100%')
      }

      Column({ space: 12 }) {
        if (this.courses().length === 0) {
          Text('暂无课程')
            .fontSize(14)
            .fontColor('#667085')
            .padding(14)
            .width('100%')
            .backgroundColor(Color.White)
            .borderRadius(8)
        } else {
          ForEach(this.courses(), (course: CourseInfo) => {
            CourseCard({
              course: course,
              selected: this.currentCourseId() === course.id,
              onChoose: (courseId: string) => {
                this.activeCourseId = courseId;
                this.syncSessionToSlider(courseId);
                this.publishMessage = LocalDatabase.isAttendanceOpen(courseId) ? '该课程已发布签到' : '';
                this.onSelect(courseId);
              }
            })
          }, (course: CourseInfo) => `${course.id}-${this.currentCourseId() === course.id ? 'selected' : 'normal'}`)
        }
      }
      .width('100%')
    }
    .padding({ left: 18, right: 18, top: 18, bottom: 28 })
    .width('100%')
    .constraintSize({ minHeight: '100%' })
  }

}

