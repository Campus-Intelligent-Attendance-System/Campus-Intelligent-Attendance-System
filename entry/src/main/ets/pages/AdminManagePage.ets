import { LocalDatabase } from '../data/LocalDatabase';
import { AttendanceRecord, CampusUser, ClassInfo, CourseInfo, LeaveRequest, Role, StudentInfo } from '../model/AttendanceModels';
import { MetricTile } from '../components/MetricTile';

@Component
export struct AdminManagePage {
  @Prop selectedCourseId: string = 'course-001';
  onCourseChange: (courseId: string) => void = () => {};
  onRefresh: () => void = () => {};
  @State courseName: string = '新课程';
  @State classId: string = 'class-001';
  @State teacherId: string = 'teacher-001';
  @State room: string = '教学楼 A101';
  @State weekday: string = '周一';
  @State startTime: string = '08:30';
  @State endTime: string = '10:05';
  @State message: string = '';
  @State activeCourseId: string = '';

  aboutToAppear() {
    this.activeCourseId = this.selectedCourseId;
  }

  private firstCourseId(): string {
    const courses: CourseInfo[] = LocalDatabase.listCourses();
    return courses.length > 0 ? courses[0].id : '';
  }

  private currentCourseId(): string {
    return this.activeCourseId.length > 0 ? this.activeCourseId : this.selectedCourseId;
  }

  private teacherCount(): number {
    return LocalDatabase.listUsers().filter((item: CampusUser) => item.role === Role.TEACHER).length;
  }

  private addCourse(): void {
    if (this.courseName.trim().length === 0 || this.classId.trim().length === 0 || this.teacherId.trim().length === 0) {
      this.message = '请填写课程名称、班级ID和老师ID';
      return;
    }
    const course: CourseInfo = {
      id: `course-${new Date().getTime()}`,
      name: this.courseName.trim(),
      classId: this.classId.trim(),
      teacherId: this.teacherId.trim(),
      room: this.room.trim().length > 0 ? this.room.trim() : '教学楼 A101',
      weekday: this.weekday.trim().length > 0 ? this.weekday.trim() : '周一',
      startTime: this.startTime.trim().length > 0 ? this.startTime.trim() : '08:30',
      endTime: this.endTime.trim().length > 0 ? this.endTime.trim() : '10:05',
      fence: { name: '默认教学区', latitude: 31.23046, longitude: 121.47370, radiusMeters: 160 }
    };
    LocalDatabase.addCourse(course);
    this.activeCourseId = course.id;
    this.onCourseChange(course.id);
    this.message = '课程已添加';
    this.courseName = '新课程';
    this.onRefresh();
  }

  private deleteCourse(courseId: string): void {
    LocalDatabase.deleteCourse(courseId);
    if (this.currentCourseId() === courseId) {
      const nextCourseId: string = this.firstCourseId();
      this.activeCourseId = nextCourseId;
      this.onCourseChange(nextCourseId);
    }
    this.message = '课程已删除';
    this.onRefresh();
  }

  private selectCourse(courseId: string): void {
    this.activeCourseId = courseId;
    this.onCourseChange(courseId);
  }

  build() {
    Column({ space: 16 }) {
      Column({ space: 4 }) {
        Text('后台管理')
          .fontSize(22)
          .fontWeight(FontWeight.Bold)
          .fontColor('#101828')
        Text('老师、课程、学生、考勤记录数据维护')
          .fontSize(13)
          .fontColor('#667085')
      }
      .alignItems(HorizontalAlign.Start)
      .width('100%')

      Column({ space: 10 }) {
        Row({ space: 10 }) {
          MetricTile({ label: '老师', value: `${this.teacherCount()}`, tone: '#1E8A5A' })
          MetricTile({ label: '课程', value: `${LocalDatabase.listCourses().length}`, tone: '#2D5BFF' })
        }
        .width('100%')
        Row({ space: 10 }) {
          MetricTile({ label: '学生', value: `${LocalDatabase.listStudents().length}`, tone: '#B7791F' })
          MetricTile({ label: '考勤记录', value: `${LocalDatabase.listRecords().length}`, tone: '#5A4FCF' })
        }
        .width('100%')
      }
      .width('100%')

      this.CourseForm()
      this.CourseTable()
      this.TableBlock('老师表', LocalDatabase.listUsers().filter((item: CampusUser) => item.role === Role.TEACHER)
        .map((item: CampusUser) => `${item.teacherId} · ${item.name} · ${item.account}`))
      this.TableBlock('班级表', LocalDatabase.listClasses().map((item: ClassInfo) => `${item.id} · ${item.name} · ${item.studentCount}人`))
      this.TableBlock('学生表', LocalDatabase.listStudents().map((item: StudentInfo) => `${item.name} · ${item.classId} · ${item.deviceId}`))
      this.TableBlock('记录/请假表', LocalDatabase.listRecords().map((item: AttendanceRecord) => `${item.studentId} · ${item.courseId} · ${item.status}`)
        .concat(LocalDatabase.listLeaves().map((item: LeaveRequest) => `${item.studentId} · ${item.courseId} · ${item.status}`)))
    }
    .padding({ left: 18, right: 18, top: 18, bottom: 28 })
    .width('100%')
    .constraintSize({ minHeight: '100%' })
  }

  @Builder
  private CourseForm() {
    Column({ space: 10 }) {
      Text('添加课程')
        .fontSize(16)
        .fontWeight(FontWeight.Bold)
        .fontColor('#101828')
        .width('100%')

      TextInput({ text: this.courseName, placeholder: '课程名称' })
        .height(42)
        .fontSize(14)
        .backgroundColor('#F8FAFC')
        .borderRadius(8)
        .onChange((value: string) => {
          this.courseName = value;
        })
      Row({ space: 8 }) {
        TextInput({ text: this.classId, placeholder: '班级ID' })
          .height(42)
          .fontSize(14)
          .backgroundColor('#F8FAFC')
          .borderRadius(8)
          .layoutWeight(1)
          .onChange((value: string) => {
            this.classId = value;
          })
        TextInput({ text: this.teacherId, placeholder: '老师ID' })
          .height(42)
          .fontSize(14)
          .backgroundColor('#F8FAFC')
          .borderRadius(8)
          .layoutWeight(1)
          .onChange((value: string) => {
            this.teacherId = value;
          })
      }
      .width('100%')
      TextInput({ text: this.room, placeholder: '教室' })
        .height(42)
        .fontSize(14)
        .backgroundColor('#F8FAFC')
        .borderRadius(8)
        .onChange((value: string) => {
          this.room = value;
        })
      Row({ space: 8 }) {
        TextInput({ text: this.weekday, placeholder: '周几' })
          .height(42)
          .fontSize(14)
          .backgroundColor('#F8FAFC')
          .borderRadius(8)
          .layoutWeight(1)
          .onChange((value: string) => {
            this.weekday = value;
          })
        TextInput({ text: this.startTime, placeholder: '开始' })
          .height(42)
          .fontSize(14)
          .backgroundColor('#F8FAFC')
          .borderRadius(8)
          .layoutWeight(1)
          .onChange((value: string) => {
            this.startTime = value;
          })
        TextInput({ text: this.endTime, placeholder: '结束' })
          .height(42)
          .fontSize(14)
          .backgroundColor('#F8FAFC')
          .borderRadius(8)
          .layoutWeight(1)
          .onChange((value: string) => {
            this.endTime = value;
          })
      }
      .width('100%')

      Button('添加课程')
        .height(40)
        .fontSize(14)
        .backgroundColor('#2D5BFF')
        .borderRadius(8)
        .onClick(() => this.addCourse())

      if (this.message.length > 0) {
        Text(this.message)
          .fontSize(12)
          .fontColor('#667085')
          .width('100%')
      }
    }
    .alignItems(HorizontalAlign.Start)
    .padding(14)
    .backgroundColor(Color.White)
    .border({ width: 1, color: '#E4E7EC' })
    .borderRadius(8)
    .width('100%')
  }

  @Builder
  private CourseTable() {
    Column({ space: 10 }) {
      Text('课程表')
        .fontSize(16)
        .fontWeight(FontWeight.Bold)
        .fontColor('#101828')
        .width('100%')
      ForEach(LocalDatabase.listCourses(), (course: CourseInfo) => {
        Row({ space: 10 }) {
          Column({ space: 4 }) {
            Text(course.name)
              .fontSize(14)
              .fontWeight(FontWeight.Bold)
              .fontColor('#101828')
              .maxLines(1)
            Text(`${course.classId} · ${course.teacherId} · ${course.weekday} ${course.startTime}`)
              .fontSize(12)
              .fontColor('#667085')
              .maxLines(1)
          }
          .alignItems(HorizontalAlign.Start)
          .layoutWeight(1)
          Button('选择')
            .height(32)
            .fontSize(12)
            .backgroundColor('#2D5BFF')
            .borderRadius(7)
            .onClick(() => this.selectCourse(course.id))
          Button('删除')
            .height(32)
            .fontSize(12)
            .backgroundColor('#C53030')
            .borderRadius(7)
            .onClick(() => this.deleteCourse(course.id))
        }
        .padding(10)
        .width('100%')
        .backgroundColor(this.currentCourseId() === course.id ? '#F2F6FF' : '#F8FAFC')
        .border({ width: this.currentCourseId() === course.id ? 2 : 1, color: this.currentCourseId() === course.id ? '#2D5BFF' : '#F8FAFC' })
        .borderRadius(6)
      }, (course: CourseInfo) => course.id)
    }
    .alignItems(HorizontalAlign.Start)
    .padding(14)
    .backgroundColor(Color.White)
    .border({ width: 1, color: '#E4E7EC' })
    .borderRadius(8)
    .width('100%')
  }

  @Builder
  private TableBlock(title: string, rows: string[]) {
    Column({ space: 10 }) {
      Text(title)
        .fontSize(16)
        .fontWeight(FontWeight.Bold)
        .fontColor('#101828')
        .width('100%')
      ForEach(rows, (row: string) => {
        Text(row)
          .fontSize(13)
          .fontColor('#475467')
          .maxLines(1)
          .padding(10)
          .width('100%')
          .backgroundColor('#F8FAFC')
          .borderRadius(6)
      }, (row: string) => row)
    }
    .alignItems(HorizontalAlign.Start)
    .padding(14)
    .backgroundColor(Color.White)
    .border({ width: 1, color: '#E4E7EC' })
    .borderRadius(8)
    .width('100%')
  }
}
