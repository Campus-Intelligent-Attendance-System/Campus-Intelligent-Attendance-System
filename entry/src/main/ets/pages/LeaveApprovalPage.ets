import { LocalDatabase } from '../data/LocalDatabase';
import { CampusUser, CourseInfo, LeaveRequest, LeaveStatus, Role, StudentInfo } from '../model/AttendanceModels';
import { LeaveService } from '../services/LeaveService';
import { leaveStatusColor, StatusPill } from '../components/StatusPill';

@Component
export struct LeaveApprovalPage {
  user: CampusUser = { id: 'student-001', name: '陈小宇', account: 'student01', password: '123456', role: Role.STUDENT, avatarColor: '#D35400', classId: 'class-001', deviceId: 'HW-MATE-60-001' };
  @Prop selectedCourseId: string = 'course-001';
  onRefresh: () => void = () => {};
  @State reason: string = '因学院活动需要请假，请老师审批';
  @State leaveMessage: string = '';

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

  private leaves(): LeaveRequest[] {
    if (this.user.role === Role.STUDENT) {
      return LocalDatabase.listLeaves().filter((item: LeaveRequest) => item.studentId === this.user.id);
    }
    if (this.user.role === Role.ADMIN) {
      return LocalDatabase.listLeaves();
    }
    return LocalDatabase.listLeaves().filter((item: LeaveRequest) => {
      const course: CourseInfo | undefined = LocalDatabase.findCourse(item.courseId);
      return course !== undefined && course.teacherId === this.user.teacherId && item.courseId === this.course().id;
    });
  }

  private studentName(studentId: string): string {
    const student: StudentInfo | undefined = LocalDatabase.findStudent(studentId);
    return student ? student.name : studentId;
  }

  private submitLeave(): void {
    if (this.course().id.length === 0 || this.user.role !== Role.STUDENT || this.user.classId !== this.course().classId) {
      this.leaveMessage = '只能向自己班级的课程提交请假';
      return;
    }
    LeaveService.submitLeave(this.user.id, this.course().id, this.reason);
    this.leaveMessage = '请假申请已提交';
    this.onRefresh();
  }

  private canApprove(leave: LeaveRequest): boolean {
    if (this.user.role === Role.ADMIN) {
      return true;
    }
    if (this.user.role !== Role.TEACHER) {
      return false;
    }
    const course: CourseInfo | undefined = LocalDatabase.findCourse(leave.courseId);
    return course !== undefined && course.teacherId === this.user.teacherId;
  }

  private approveLeave(leave: LeaveRequest): void {
    if (!this.canApprove(leave)) {
      this.leaveMessage = '只有授课教师和管理员可以审批';
      return;
    }
    LeaveService.approve(leave.id, this.user.name, '审批通过');
    this.onRefresh();
  }

  private rejectLeave(leave: LeaveRequest): void {
    if (!this.canApprove(leave)) {
      this.leaveMessage = '只有授课教师和管理员可以审批';
      return;
    }
    LeaveService.reject(leave.id, this.user.name, '材料不足');
    this.onRefresh();
  }

  build() {
    Column({ space: 16 }) {
      Column({ space: 4 }) {
        Text(this.user.role === Role.STUDENT ? '请假申请' : '请假审批')
          .fontSize(22)
          .fontWeight(FontWeight.Bold)
          .fontColor('#101828')
        Text(this.user.role === Role.STUDENT ? `${this.course().name} · 只显示我的申请` : '教师处理本课程待审批申请')
          .fontSize(13)
          .fontColor('#667085')
      }
      .alignItems(HorizontalAlign.Start)
      .width('100%')

      if (this.user.role === Role.STUDENT) {
        if (this.user.classId === this.course().classId) {
          Column({ space: 10 }) {
            TextArea({ text: this.reason, placeholder: '请输入请假原因' })
              .height(88)
              .fontSize(14)
              .backgroundColor('#F8FAFC')
              .borderRadius(8)
              .onChange((value: string) => {
                this.reason = value;
              })
            Button('提交请假申请')
              .height(40)
              .fontSize(14)
              .backgroundColor('#2D5BFF')
              .borderRadius(8)
              .onClick(() => this.submitLeave())
          }
          .padding(14)
          .backgroundColor(Color.White)
          .border({ width: 1, color: '#E4E7EC' })
          .borderRadius(8)
          .width('100%')
        } else {
          Text('你不属于该课程班级，不能提交请假')
            .fontSize(13)
            .fontColor('#B7791F')
            .padding(12)
            .width('100%')
            .backgroundColor('#FFF7E6')
            .borderRadius(8)
        }
      }

      if (this.leaveMessage.length > 0) {
        Text(this.leaveMessage)
          .fontSize(13)
          .fontColor(this.leaveMessage.includes('已提交') ? '#1E8A5A' : '#C53030')
          .width('100%')
      }

      Column({ space: 10 }) {
        ForEach(this.leaves(), (leave: LeaveRequest) => {
          Column({ space: 10 }) {
            Column({ space: 5 }) {
              Row({ space: 8 }) {
                Text(this.studentName(leave.studentId))
                  .fontSize(15)
                  .fontWeight(FontWeight.Bold)
                  .fontColor('#101828')
                StatusPill({ label: leave.status, tone: leaveStatusColor(leave.status) })
              }
              Text(leave.reason)
                .fontSize(13)
                .fontColor('#475467')
                .maxLines(2)
              Text(`申请 ${leave.applyTime}${leave.approveTime ? ` · 审批 ${leave.approveTime}` : ''}`)
                .fontSize(12)
                .fontColor('#98A2B3')
            }
            .alignItems(HorizontalAlign.Start)
            .width('100%')

            if (leave.status === LeaveStatus.PENDING && this.canApprove(leave)) {
              Row({ space: 8 }) {
                Button('通过')
                  .height(34)
                  .fontSize(12)
                  .backgroundColor('#1E8A5A')
                  .borderRadius(7)
                  .onClick(() => this.approveLeave(leave))
                Button('驳回')
                  .height(34)
                  .fontSize(12)
                  .backgroundColor('#C53030')
                  .borderRadius(7)
                  .onClick(() => this.rejectLeave(leave))
              }
              .width('100%')
            }
          }
          .padding(14)
          .width('100%')
          .backgroundColor(Color.White)
          .border({ width: 1, color: '#E4E7EC' })
          .borderRadius(8)
        }, (leave: LeaveRequest) => leave.id)
      }
      .width('100%')
    }
    .padding({ left: 18, right: 18, top: 18, bottom: 28 })
    .width('100%')
    .constraintSize({ minHeight: '100%' })
  }
}

