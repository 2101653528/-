import router from '@ohos.router'

@Entry
@Component
struct SplashIndex {
  build() {
    Column() {
      Image($r('app.media.logo'))
        .width(100)
        .margin({ top: 120 })
      Text('欢迎使用智能待办助手')
        .fontSize(15)
        .fontColor('#182431')
        .fontWeight(700)
        .letterSpacing(0.1)
        .opacity(0.6)
        .margin({ top: 20, bottom: 140 })
      Image($r('app.media.titlePhoto'))
        .width('80%')
      Column() {
        Button('进入应用')
          .width(200)
          .height(50)
          .fontSize(16)
          .fontColor(Color.White)
          .backgroundColor('#FF59A6EF')
          .borderRadius(25)
          .onClick(() => {
            router.replaceUrl({ url: 'pages/MainIndex' })
          })
      }
      .width('100%')
      .margin({ top: 50 })
    }
    .width('100%')
    .height('100%')
    .backgroundImage($r('app.media.welcomeBg'))
    .backgroundImageSize({ width: '100%', height: '100%' })
    .backgroundImagePosition({ x: 0, y: 0 })
  }
}