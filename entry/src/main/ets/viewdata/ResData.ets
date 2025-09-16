import {banner} from "../viewdata/home/banner"

export interface ResData<T>{
  errno:number,
  errmsg:string,
  data:T
}
/*首页的数据*/
export interface HomeData{
  banner:Array<banner>
}

export  interface CatelogData{}
