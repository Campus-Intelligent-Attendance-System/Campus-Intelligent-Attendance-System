import { LocalDatabase } from '../data/LocalDatabase';
import { CampusUser, NavItem, Role } from '../model/AttendanceModels';
import { CourseListPage } from './CourseListPage';
import { AttendanceDetailPage } from './AttendanceDetailPage';
import { ReportPage } from './ReportPage';
import { LeaveApprovalPage } from './LeaveApprovalPage';
import { AdminManagePage } from './AdminManagePage';

const STUDENT_NAV: NavItem[] = [
  { key: 'courses', label: '课程', icon: '课', roles: [Role.STUDENT] },
  { key: 'detail', label: '签到', icon: '勤', roles: [Role.STUDENT] },
  { key: 'report', label: '统计', icon: '图', roles: [Role.STUDENT] },
  { key: 'leave', label: '请假', icon: '假', roles: [Role.STUDENT] }
];

const TEACHER_NAV: NavItem[] = [
  { key: 'courses', label: '授课', icon: '课', roles: [Role.TEACHER] },
  { key: 'detail', label: '考勤', icon: '勤', roles: [Role.TEACHER] },
  { key: 'leave', label: '审批', icon: '审', roles: [Role.TEACHER] },
  { key: 'report', label: '报表', icon: '图', roles: [Role.TEACHER] }
];

const ADMIN_NAV: NavItem[] = [
  { key: 'admin', label: '管理', icon: '管', roles: [Role.ADMIN] },
  { key: 'courses', label: '课程', icon: '课', roles: [Role.ADMIN] },
  { key: 'report', label: '报表', icon: '图', roles: [Role.ADMIN] }
];

@Entry
@Component
struct MainPage {
  private pathStack: NavPathStack = new NavPathStack();
  @State loggedIn: boolean = false;
  @State activeUserId: string = '';
  @State loginAccount: string = 'admin';
  @State loginPassword: string = '123456';
  @State loginMessage: string = '';
  @State selectedNav: string = 'courses';
  @State selectedCourseId: string = 'course-001';
  @State riskMode: boolean = false;
  @State isCompact: boolean = true;
  @State refreshKey: number = 0;

  private activeUser(): CampusUser {
    const fallback: CampusUser = LocalDatabase.listUsers()[2];
    const user: CampusUser | undefined = LocalDatabase.listUsers().find((item: CampusUser) => item.id === this.activeUserId);
    return user ? user : fallback;
  }

  private navItemsFor(user: CampusUser): NavItem[] {
    if (user.role === Role.ADMIN) {
      return ADMIN_NAV;
    }
    if (user.role === Role.TEACHER) {
      return TEACHER_NAV;
    }
    return STUDENT_NAV;
  }

  private firstCourseIdFor(user: CampusUser): string {
    if (user.role === Role.TEACHER && user.teacherId) {
      const teacherCourses = LocalDatabase.getCoursesByTeacher(user.teacherId);
      return teacherCourses.length > 0 ? teacherCourses[0].id : '';
    }
    if (user.role === Role.STUDENT && user.classId) {
      const classCourses = LocalDatabase.getCoursesByClass(user.classId);
      return classCourses.length > 0 ? classCourses[0].id : '';
    }
    const courses = LocalDatabase.listCourses();
    return courses.length > 0 ? courses[0].id : '';
  }

  private defaultNavFor(user: CampusUser): string {
    if (user.role === Role.ADMIN) {
      return 'admin';
    }
    return 'courses';
  }

  private refresh(): void {
    this.refreshKey += 1;
  }

  private login(user: CampusUser): void {
    this.activeUserId = user.id;
    this.selectedCourseId = this.firstCourseIdFor(user);
    this.selectedNav = this.defaultNavFor(user);
    this.loggedIn = true;
    this.loginMessage = '';
    this.refresh();
  }

  private loginByPassword(): void {
    const user: CampusUser | undefined = LocalDatabase.login(this.loginAccount.trim(), this.loginPassword.trim());
    if (user) {
      this.login(user);
    } else {
      this.loginMessage = '账号或密码错误，默认密码为 123456';
    }
  }

  private logout(): void {
    this.loggedIn = false;
    this.activeUserId = '';
    this.selectedNav = 'courses';
    this.refresh();
  }

  build() {
    Navigation(this.pathStack) {
      Column() {
        if (!this.loggedIn) {
          this.LoginView()
        } else {
          this.AppShell()
        }
      }
      .width('100%')
      .height('100%')
      .backgroundColor('#F5F7FB')
      .onAreaChange((oldArea: Area, newArea: Area) => {
        this.isCompact = Number(newArea.width) < 700;
      })
    }
    .title('校园智能考勤系统')
    .mode(NavigationMode.Stack)
    .hideTitleBar(true)
  }

  @Builder
  private LoginView() {
    Column({ space: 20 }) {
      Blank()
      Column({ space: 8 }) {
        Text('校园智能考勤')
          .fontSize(30)
          .fontWeight(FontWeight.Bold)
          .fontColor('#101828')
        Text('请输入账号密码登录，默认密码 123456')
          .fontSize(14)
          .fontColor('#667085')
          .textAlign(TextAlign.Center)
      }
      .width('100%')

      Column({ space: 12 }) {
        TextInput({ text: this.loginAccount, placeholder: '账号：admin / teacher01 / student01' })
          .height(46)
          .fontSize(15)
          .backgroundColor('#F8FAFC')
          .borderRadius(8)
          .padding({ left: 12, right: 12 })
          .onChange((value: string) => {
            this.loginAccount = value;
          })
        TextInput({ text: this.loginPassword, placeholder: '密码：123456' })
          .height(46)
          .fontSize(15)
          .backgroundColor('#F8FAFC')
          .borderRadius(8)
          .padding({ left: 12, right: 12 })
          .onChange((value: string) => {
            this.loginPassword = value;
          })
        Button('登录')
          .height(44)
          .fontSize(15)
          .backgroundColor('#2D5BFF')
          .borderRadius(8)
          .onClick(() => this.loginByPassword())

        if (this.loginMessage.length > 0) {
          Text(this.loginMessage)
            .fontSize(12)
            .fontColor('#C53030')
            .width('100%')
        }

        Row({ space: 10 }) {
          this.AccountTip('老师', 'teacher01', '#1E8A5A')
          this.AccountTip('学生', 'student01', '#D35400')
        }
        .width('100%')
      }
      .padding(16)
      .backgroundColor(Color.White)
      .border({ width: 1, color: '#E4E7EC' })
      .borderRadius(12)
      .width(this.isCompact ? '92%' : 420)

      Blank()
    }
    .width('100%')
    .height('100%')
    .padding({ left: 16, right: 16 })
  }

  @Builder
  private AccountTip(label: string, account: string, color: string) {
    Row({ space: 8 }) {
      Text(label.substring(0, 1))
        .fontSize(14)
        .fontWeight(FontWeight.Bold)
        .fontColor(Color.White)
        .textAlign(TextAlign.Center)
        .width(32)
        .height(32)
        .backgroundColor(color)
        .borderRadius(16)
      Column({ space: 2 }) {
        Text(label)
          .fontSize(14)
          .fontWeight(FontWeight.Bold)
          .fontColor('#101828')
        Text(account)
          .fontSize(12)
          .fontColor('#667085')
      }
      .alignItems(HorizontalAlign.Start)
    }
    .layoutWeight(1)
    .padding(10)
    .backgroundColor('#F8FAFC')
    .borderRadius(8)
    .onClick(() => {
      this.loginAccount = account;
      this.loginPassword = '123456';
    })
  }

  private roleHint(role: Role): string {
    if (role === Role.ADMIN) {
      return '后台数据、班级课程、全校统计';
    }
    if (role === Role.TEACHER) {
      return '授课考勤、异常查看、请假审批';
    }
    return '课程签到、请假申请、个人统计';
  }

  @Builder
  private AppShell() {
    Column() {
      this.TopBar()
      if (this.isCompact) {
        Column() {
          this.ContentArea()
        }
        .layoutWeight(1)
        .width('100%')
        this.BottomNav()
      } else {
        Row() {
          this.SideNav()
          this.ContentArea()
        }
        .layoutWeight(1)
        .width('100%')
      }
    }
    .width('100%')
    .height('100%')
  }

  @Builder
  private TopBar() {
    Row({ space: 10 }) {
      Column({ space: 2 }) {
        Text(this.isCompact ? '校园考勤' : '校园智能考勤系统')
          .fontSize(this.isCompact ? 20 : 22)
          .fontWeight(FontWeight.Bold)
          .fontColor('#101828')
          .maxLines(1)
        Text(`${this.activeUser().name} · ${this.activeUser().role}`)
          .fontSize(12)
          .fontColor('#667085')
          .maxLines(1)
      }
      .alignItems(HorizontalAlign.Start)
      .layoutWeight(1)

      Text('退出')
        .fontSize(13)
        .fontColor('#FFFFFF')
        .fontWeight(FontWeight.Medium)
        .padding({ left: 12, right: 12, top: 8, bottom: 8 })
        .backgroundColor('#101828')
        .borderRadius(8)
        .onClick(() => this.logout())
    }
    .height(this.isCompact ? 64 : 76)
    .padding({ left: this.isCompact ? 14 : 20, right: this.isCompact ? 14 : 20 })
    .backgroundColor(Color.White)
    .border({ width: 1, color: '#E4E7EC' })
  }

  @Builder
  private ContentArea() {
    Scroll() {
      Column() {
        if (this.selectedNav === 'courses') {
          CourseListPage({
            user: this.activeUser(),
            selectedCourseId: this.selectedCourseId,
            onSelect: (courseId: string) => {
              this.selectedCourseId = courseId;
              this.refresh();
            },
            onRefresh: () => this.refresh()
          })
        } else if (this.selectedNav === 'detail') {
          AttendanceDetailPage({
            user: this.activeUser(),
            selectedCourseId: this.selectedCourseId,
            riskMode: this.riskMode,
            onRiskModeChange: (value: boolean) => {
              this.riskMode = value;
              this.refresh();
            },
            onRefresh: () => this.refresh()
          })
        } else if (this.selectedNav === 'report') {
          ReportPage({ user: this.activeUser(), selectedCourseId: this.selectedCourseId })
        } else if (this.selectedNav === 'leave') {
          LeaveApprovalPage({ user: this.activeUser(), selectedCourseId: this.selectedCourseId, onRefresh: () => this.refresh() })
        } else {
          AdminManagePage({
            selectedCourseId: this.selectedCourseId,
            onCourseChange: (courseId: string) => {
              this.selectedCourseId = courseId;
              this.refresh();
            },
            onRefresh: () => this.refresh()
          })
        }
      }
      .width('100%')
      .constraintSize({ minHeight: '100%' })
    }
    .layoutWeight(1)
    .height('100%')
    .width('100%')
  }

  @Builder
  private SideNav() {
    Column({ space: 8 }) {
      Text(this.activeUser().role)
        .fontSize(13)
        .fontWeight(FontWeight.Bold)
        .fontColor('#667085')
        .padding({ left: 12, top: 12, bottom: 4 })
        .width('100%')

      ForEach(this.navItemsFor(this.activeUser()), (item: NavItem) => {
        this.NavButton(item, false)
      }, (item: NavItem) => item.key)

      Blank()
      Column({ space: 6 }) {
        Text('设备适配')
          .fontSize(13)
          .fontWeight(FontWeight.Bold)
          .fontColor('#101828')
        Text(this.activeUser().role === Role.TEACHER ? '宽屏展示班级考勤大屏' : '手机端单栏操作更清爽')
          .fontSize(12)
          .fontColor('#667085')
          .maxLines(2)
      }
      .alignItems(HorizontalAlign.Start)
      .padding(12)
      .backgroundColor('#FFFFFF')
      .border({ width: 1, color: '#E4E7EC' })
      .borderRadius(8)
    }
    .width(220)
    .height('100%')
    .padding(10)
    .backgroundColor('#F5F7FB')
    .border({ width: 1, color: '#E4E7EC' })
  }

  @Builder
  private BottomNav() {
    Row({ space: 4 }) {
      ForEach(this.navItemsFor(this.activeUser()), (item: NavItem) => {
        this.NavButton(item, true)
      }, (item: NavItem) => item.key)
    }
    .height(66)
    .width('100%')
    .padding({ left: 8, right: 8, top: 6, bottom: 6 })
    .backgroundColor(Color.White)
    .border({ width: 1, color: '#E4E7EC' })
  }

  @Builder
  private NavButton(item: NavItem, compact: boolean) {
    if (compact) {
      Column({ space: 3 }) {
        Text(item.icon)
          .fontSize(13)
          .fontWeight(FontWeight.Bold)
          .fontColor(this.selectedNav === item.key ? '#FFFFFF' : '#2D5BFF')
          .textAlign(TextAlign.Center)
          .width(28)
          .height(26)
          .backgroundColor(this.selectedNav === item.key ? '#101828' : '#EAF0FF')
          .borderRadius(7)
        Text(item.label)
          .fontSize(11)
          .fontColor(this.selectedNav === item.key ? '#101828' : '#667085')
          .maxLines(1)
      }
      .layoutWeight(1)
      .height(52)
      .justifyContent(FlexAlign.Center)
      .borderRadius(8)
      .onClick(() => {
        this.selectedNav = item.key;
        this.refresh();
      })
    } else {
      Row({ space: 10 }) {
        Text(item.icon)
          .fontSize(14)
          .fontWeight(FontWeight.Bold)
          .fontColor(this.selectedNav === item.key ? '#FFFFFF' : '#2D5BFF')
          .textAlign(TextAlign.Center)
          .width(28)
          .height(28)
          .backgroundColor(this.selectedNav === item.key ? '#101828' : '#EAF0FF')
          .borderRadius(6)
        Text(item.label)
          .fontSize(14)
          .fontWeight(FontWeight.Medium)
          .fontColor(this.selectedNav === item.key ? '#101828' : '#475467')
          .layoutWeight(1)
          .maxLines(1)
      }
      .height(44)
      .padding({ left: 10, right: 10 })
      .backgroundColor(this.selectedNav === item.key ? '#FFFFFF' : '#F5F7FB')
      .border({ width: 1, color: this.selectedNav === item.key ? '#D0D5DD' : '#F5F7FB' })
      .borderRadius(8)
      .onClick(() => {
        this.selectedNav = item.key;
        this.refresh();
      })
    }
  }
}
