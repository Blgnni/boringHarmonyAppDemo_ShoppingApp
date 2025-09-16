import {httpReq} from "../utils/request";
import { HomeData,ResData } from "../viewdata/ResData";

export const GetHome=():Promise<ResData<HomeData>>=>{
  return httpReq.get("/wx/home/index")
}