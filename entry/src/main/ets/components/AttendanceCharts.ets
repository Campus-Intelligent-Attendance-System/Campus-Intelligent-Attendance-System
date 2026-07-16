import { ClassReport, TrendPoint } from '../model/AttendanceModels';

@Component
export struct AttendanceBarChart {
  report: ClassReport = { classId: '', courseId: '', present: 0, late: 0, leave: 0, abnormal: 0, absent: 0, attendanceRate: 0 };

  private total(): number {
    return Math.max(1, this.report.present + this.report.late + this.report.leave + this.report.abnormal + this.report.absent);
  }

  @Builder
  private Bar(label: string, value: number, color: string) {
    Column({ space: 6 }) {
      Stack({ alignContent: Alignment.Bottom }) {
        Rect()
          .fill('#EEF2F6')
          .width(28)
          .height(118)
          .radius(6)
        Rect()
          .fill(color)
          .width(28)
          .height(Math.max(10, value * 118 / this.total()))
          .radius(6)
      }
      Text(`${value}`)
        .fontSize(12)
        .fontColor('#101828')
      Text(label)
        .fontSize(11)
        .fontColor('#667085')
        .maxLines(1)
    }
    .layoutWeight(1)
    .alignItems(HorizontalAlign.Center)
  }

  build() {
    Column({ space: 14 }) {
      Row() {
        Text('班级出勤率')
          .fontSize(16)
          .fontWeight(FontWeight.Bold)
          .fontColor('#101828')
          .layoutWeight(1)
        Text(`${this.report.attendanceRate}%`)
          .fontSize(24)
          .fontWeight(FontWeight.Bold)
          .fontColor('#1E8A5A')
      }
      Row({ space: 12 }) {
        this.Bar('正常', this.report.present, '#1E8A5A')
        this.Bar('迟到', this.report.late, '#B7791F')
        this.Bar('请假', this.report.leave, '#5A4FCF')
        this.Bar('异常', this.report.abnormal, '#C53030')
        this.Bar('缺勤', this.report.absent, '#667085')
      }
      .height(168)
    }
    .padding(16)
    .backgroundColor(Color.White)
    .border({ width: 1, color: '#E4E7EC' })
    .borderRadius(8)
  }
}

@Component
export struct TrendChart {
  points: TrendPoint[] = [];

  @Builder
  private TrendBar(point: TrendPoint) {
    Column({ space: 8 }) {
      Stack({ alignContent: Alignment.Bottom }) {
        Rect()
          .fill('#EEF2F6')
          .width(22)
          .height(108)
          .radius(5)
        Rect()
          .fill(point.value >= 90 ? '#1E8A5A' : '#2D5BFF')
          .width(22)
          .height(Math.max(10, point.value))
          .radius(5)
      }
      Text(`${point.value}%`)
        .fontSize(11)
        .fontColor('#101828')
      Text(point.label)
        .fontSize(11)
        .fontColor('#667085')
        .maxLines(1)
    }
    .layoutWeight(1)
    .alignItems(HorizontalAlign.Center)
  }

  build() {
    Column({ space: 14 }) {
      Text('个人考勤趋势')
        .fontSize(16)
        .fontWeight(FontWeight.Bold)
        .fontColor('#101828')
        .width('100%')
      Row({ space: 8 }) {
        ForEach(this.points, (point: TrendPoint) => {
          this.TrendBar(point)
        }, (point: TrendPoint) => point.label)
      }
      .height(158)
    }
    .padding(16)
    .backgroundColor(Color.White)
    .border({ width: 1, color: '#E4E7EC' })
    .borderRadius(8)
  }
}

