import router from '@ohos.router'

@Extend(GridItem) function btnStyle() {
  .backgroundColor(Color.White)
  .opacity(0.7)
  .height(50)
  .borderRadius(15)
}

@Preview
@CustomDialog
export default struct TaskAddDialog {
  @State value: string = ''
  controller: CustomDialogController

  clickNumber(num: string): void {
    this.value += num
  }

  clickDel(): void {
    if (this.value.length > 0) {
      this.value = this.value.substring(0, this.value.length - 1)
    }
  }

  build() {
    Column() {
      Row() {
        Button() {
          Text('x')
            .fontSize(15)
            .fontColor(Color.White)
            .fontWeight(800)
        }
        .width(20)
        .height(20)
        .backgroundColor(Color.Red)
        .padding({ bottom: 5 })
        .onClick(() => {
          this.controller.close()
        })
      }
      .width('95%')
      .justifyContent(FlexAlign.End)

      Column({ space: 10 }) {
        Text('功能已移除')
          .fontSize(20)
          .fontWeight(700)
          .margin({ top: 50 })
        Text('请使用智能待办助手')
          .fontSize(14)
          .opacity(0.6)
          .margin({ top: 20 })
      }
    }
    .width('95%')
    .height('95%')
    .alignItems(HorizontalAlign.Center)
  }
}