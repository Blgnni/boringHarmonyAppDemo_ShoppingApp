import {banner} from "../../viewdata/home/banner"
@Component
export  struct SwiperList{
  @Prop banner:Array<banner>;
  build() {
    Row(){
      Swiper(){
        ForEach(this.banner,(item:banner)=>{
          Image(item.url).width("100%");
        })
      }
    }
  }
}