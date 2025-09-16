import {Home} from "../views/home/Index"
@Entry
@Component
struct Index {

  @State currentIndex:number=-1;
  @Builder
  tabItem(index:number,title:string,icon:string){
    Column(){
      Text(title).fontSize(14)
        .fontColor(index==this.currentIndex?Color.Red:"")
      Image($rawfile(icon))
        .fillColor(index==this.currentIndex?Color.Red:"")
        .width(30)
        .height(30)
    }
  }

  build() {
    Column() {
      Tabs(){
        TabContent(){
         Home()
        }.tabBar(this.tabItem(0,"精选","select.svg"))
        TabContent(){
          Text("分类...")
        }.tabBar(this.tabItem(1,"分类","type.svg"))
        TabContent(){
          Text("购物车...")
        }.tabBar(this.tabItem(2,"购物车","cart.svg"))
        TabContent(){
          Text("我的...")
        }.tabBar(this.tabItem(3,"我的","mine.svg"))
      }.vertical(false)
      .barPosition(BarPosition.End)
      .onChange((val)=>{
        this.currentIndex=val;
      })
    }
    .height('100%')
    .width('100%')
  }
}