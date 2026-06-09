@Component
export default struct AchievementContent {
  build() {
    Column() {
      Column() {
        Text('成就')
          .fontSize(20)
          .fontWeight(500)
          .fontColor(Color.White)
        Text('功能已简化')
          .fontSize(14)
          .opacity(0.6)
          .margin({ top: 20 })
      }
      .width('100%')
      .layoutWeight(1)
      .justifyContent(FlexAlign.Center)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#1a1a1a')
  }
}