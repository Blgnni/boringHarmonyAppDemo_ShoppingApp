import { SearchBth } from "./SearchBtn"
import { SwiperList } from "./SwiperList"

import { GetHome } from "../../api/Index"
import { banner } from "../../viewdata/home/banner"


@Component
export struct Home{

  @State banner:Array<banner>=[];

  async aboutToAppear(){
    const data= await GetHome();
    console.log(JSON.stringify(data));
    this.banner=data.data.banner;
  }

  build() {
    Column(){
      SearchBth()
      SwiperList({banner:this.banner});
    }
  }
}