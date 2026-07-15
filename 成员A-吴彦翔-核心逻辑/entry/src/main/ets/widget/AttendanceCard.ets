@Component
export struct AttendanceCard {
  build() {
    Column({ space: 10 }) {
      Row() {
        Text('今日考勤')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .fontColor('#101828')
          .layoutWeight(1)
        Text('2 待办')
          .fontSize(12)
          .fontColor('#C53030')
          .padding({ left: 8, right: 8, top: 4, bottom: 4 })
          .backgroundColor('#FDECEC')
          .borderRadius(6)
      }
      .width('100%')

      Column({ space: 6 }) {
        Text('08:30 移动应用开发')
          .fontSize(14)
          .fontWeight(FontWeight.Medium)
          .fontColor('#101828')
          .maxLines(1)
        Text('已签到 · 明德楼 A302')
          .fontSize(12)
          .fontColor('#1E8A5A')
          .maxLines(1)
      }
      .alignItems(HorizontalAlign.Start)
      .width('100%')
      .padding(10)
      .backgroundColor('#F0FFF7')
      .borderRadius(8)

      Row() {
        Text('待审批请假')
          .fontSize(13)
          .fontColor('#475467')
          .layoutWeight(1)
        Text('1')
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
          .fontColor('#B7791F')
      }
      .padding(10)
      .width('100%')
      .backgroundColor('#FFF8E8')
      .borderRadius(8)
    }
    .padding(14)
    .width('100%')
    .height('100%')
    .backgroundColor('#FFFFFF')
  }
}

