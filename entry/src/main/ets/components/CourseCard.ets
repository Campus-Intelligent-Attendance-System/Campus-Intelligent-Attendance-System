import { CourseInfo } from '../model/AttendanceModels';

@Component
export struct CourseCard {
  course: CourseInfo = {
    id: '',
    name: '',
    classId: '',
    teacherId: '',
    room: '',
    weekday: '',
    startTime: '',
    endTime: '',
    fence: { name: '', latitude: 0, longitude: 0, radiusMeters: 0 }
  };
  @Prop selected: boolean = false;
  onChoose: (courseId: string) => void = () => {};

  build() {
    Column({ space: 10 }) {
      Row() {
        Text(this.course.name)
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .fontColor('#101828')
          .layoutWeight(1)
          .maxLines(1)
        Text(this.course.weekday)
          .fontSize(12)
          .fontColor(this.selected ? '#FFFFFF' : '#2D5BFF')
          .padding({ left: 8, right: 8, top: 4, bottom: 4 })
          .backgroundColor(this.selected ? '#2D5BFF' : '#EAF0FF')
          .borderRadius(6)
      }

      Text(`${this.course.room} · ${this.course.startTime}-${this.course.endTime}`)
        .fontSize(13)
        .fontColor('#475467')
        .maxLines(1)

      Row() {
        Text(`围栏 ${this.course.fence.name}`)
          .fontSize(12)
          .fontColor('#667085')
          .layoutWeight(1)
          .maxLines(1)
        Text(`${this.course.fence.radiusMeters}m`)
          .fontSize(12)
          .fontColor('#1E8A5A')
      }
    }
    .alignItems(HorizontalAlign.Start)
    .padding(14)
    .width('100%')
    .backgroundColor(this.selected ? '#F2F6FF' : Color.White)
    .border({ width: this.selected ? 2 : 1, color: this.selected ? '#2D5BFF' : '#E4E7EC' })
    .borderRadius(8)
    .onClick(() => this.onChoose(this.course.id))
  }
}

