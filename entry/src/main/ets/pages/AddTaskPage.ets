import router from '@ohos.router'

@Entry
@Component
struct AddTaskPage {
  build() {
    Column() {
      Row() {
        Image($r('app.media.back'))
          .width(25)
      }
      .margin({ top: 10, left: 10, bottom: 10 })
      .onClick(() => {
        router.back()
      })

      Column({ space: 20 }) {
        Text('功能已移除')
          .fontSize(20)
          .fontWeight(500)
          .margin({ top: 50 })
        Text('请使用智能待办助手')
          .fontSize(14)
          .opacity(0.6)
          .margin({ top: 20 })
      }
      .width('100%')
      .layoutWeight(1)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
    .alignItems(HorizontalAlign.Start)
  }
}