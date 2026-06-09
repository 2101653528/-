@CustomDialog
export default struct DateDialog {
  controller: CustomDialogController
  date: Date = new Date()

  build() {
    Column() {
      DatePicker({
        start: new Date('2020-01-01'),
        end: new Date(),
        selected: this.date
      })
        .onChange((value: DatePickerResult) => {
          if (value.year !== undefined && value.month !== undefined && value.day !== undefined) {
            this.date.setFullYear(value.year, value.month, value.day)
          }
        })
      Row({ space: 20 }) {
        Button('取消')
          .width(120)
          .backgroundColor('#EEEEEE')
          .onClick(() => {
            this.controller.close()
          })
        Button('确定')
          .width(120)
          .backgroundColor('#FF59A6EF')
          .onClick(() => {
            AppStorage.SetOrCreate('date', this.date.getTime())
            this.controller.close()
          })
      }
    }
    .padding(12)
  }
}