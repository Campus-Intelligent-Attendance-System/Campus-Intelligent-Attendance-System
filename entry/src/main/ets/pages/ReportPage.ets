import { LocalDatabase } from '../data/LocalDatabase';
import { CampusUser, ClassInfo, ClassReport, CourseInfo, Role, TrendPoint } from '../model/AttendanceModels';
import { ReportService } from '../services/ReportService';
import { AttendanceBarChart, TrendChart } from '../components/AttendanceCharts';
import { MetricTile } from '../components/MetricTile';

@Component
export struct ReportPage {
  user: CampusUser = { id: 'student-001', name: '陈小宇', account: 'student01', password: '123456', role: Role.STUDENT, avatarColor: '#D35400', classId: 'class-001', deviceId: 'HW-MATE-60-001' };
  selectedCourseId: string = 'course-001';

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

  private classInfo(): ClassInfo {
    const classInfo: ClassInfo | undefined = LocalDatabase.listClasses().find((item: ClassInfo) => item.id === this.course().classId);
    return classInfo ? classInfo : { id: '', name: '暂无班级', major: '', grade: '', studentCount: 0, counselor: '' };
  }

  private report(): ClassReport {
    return ReportService.buildClassReport(this.course().id);
  }

  private trend(): TrendPoint[] {
    return ReportService.buildStudentTrend(this.user.id);
  }

  build() {
    Column({ space: 16 }) {
      Column({ space: 4 }) {
        Text('统计报表')
          .fontSize(22)
          .fontWeight(FontWeight.Bold)
          .fontColor('#101828')
        Text(`${this.classInfo().name} · ${this.course().name} · 本地数据实时统计`)
          .fontSize(13)
          .fontColor('#667085')
          .maxLines(1)
      }
      .alignItems(HorizontalAlign.Start)
      .width('100%')

      Row({ space: 12 }) {
        MetricTile({ label: '班级人数', value: `${this.classInfo().studentCount}`, tone: '#2D5BFF' })
        MetricTile({ label: '出勤率', value: `${this.report().attendanceRate}%`, tone: '#1E8A5A' })
        MetricTile({ label: '风险记录', value: `${this.report().abnormal}`, tone: '#C53030' })
      }

      Column({ space: 12 }) {
        AttendanceBarChart({ report: this.report() })
        TrendChart({ points: this.trend() })
      }
      .width('100%')
    }
    .padding({ left: 18, right: 18, top: 18, bottom: 28 })
    .width('100%')
    .constraintSize({ minHeight: '100%' })
  }
}

