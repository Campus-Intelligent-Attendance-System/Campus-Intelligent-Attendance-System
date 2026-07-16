@Component
export struct MetricTile {
  label: string = '';
  value: string = '';
  tone: string = '#2D5BFF';

  build() {
    Column({ space: 8 }) {
      Text(this.label)
        .fontSize(12)
        .fontColor('#667085')
        .maxLines(1)
      Text(this.value)
        .fontSize(24)
        .fontWeight(FontWeight.Bold)
        .fontColor(this.tone)
        .maxLines(1)
    }
    .alignItems(HorizontalAlign.Start)
    .padding(14)
    .height(86)
    .layoutWeight(1)
    .backgroundColor(Color.White)
    .borderRadius(8)
    .border({ width: 1, color: '#E4E7EC' })
  }
}

