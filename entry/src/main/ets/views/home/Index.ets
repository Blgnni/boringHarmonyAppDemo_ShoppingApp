import { SearchBth} from "./SearchBtn"
import { SwiperList} from "./SwiperList"
import { GetHome} from "../../api/Index"

@Entry
@Component
export struct Home{

  aboutToAppear(): void {
    const data= await GetHome();
  }

  build() {
    Column(){
      SearchBth()
      SwiperList();
    }
  }
}