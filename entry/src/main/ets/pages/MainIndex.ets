import HomeContent from '../view/home/HomeContent'
import MineContent from '../view/mine/MineContent'

@Entry
@Component
struct MainIndex {
  @State selectIndex: number = 0

  @Builder TabBarBuilder(index: number, normalIcon: ResourceStr, selIcon: ResourceStr, text: string) {
    Column() {
      Image(this.selectIndex === index ? selIcon : normalIcon)
        .width(20)
      Text(text)
        .fontSize(10)
        .fontColor(this.selectIndex === index ? '#FF59A6EF' : '#999999')
    }
  }

  build() {
    Tabs({
      barPosition: BarPosition.End,
      index: this.selectIndex
    }) {
      TabContent() {
        HomeContent()
      }
        .tabBar(this.TabBarBuilder(
          0,
          $r('app.media.ic_tabs_home_normal'),
          $r('app.media.ic_tabs_home_sel'),
          "主页"
        ))
      TabContent() {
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
        .height('100%')
        .justifyContent(FlexAlign.Center)
        .backgroundColor('#1a1a1a')
      }
        .tabBar(this.TabBarBuilder(
          1,
          $r('app.media.ic_tabs_achievement_normal'),
          $r('app.media.ic_tabs_achievement_sel'),
          "成就"
        ))
      TabContent() {
        MineContent()
      }
        .tabBar(this.TabBarBuilder(
          2,
          $r('app.media.ic_tabs_mine_normal'),
          $r('app.media.ic_tabs_mine_sel'),
          "我的"
        ))
    }
    .onChange((index: number) => {
      this.selectIndex = index
    })
  }
}