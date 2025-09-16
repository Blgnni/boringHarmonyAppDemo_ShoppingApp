import {httpReq} from "../utils/request";

export const GetHome=()=>{
  return httpReq.get("/wx/home/index")
}