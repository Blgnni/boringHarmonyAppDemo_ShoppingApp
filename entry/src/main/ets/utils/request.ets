import axios,{InternalAxiosRequestConfig,AxiosResponse} from "@ohos/axios";
/*axios 的二次封装*/
export const httpReq=axios.create({
  baseURL:"http://hmapp.net:8080",
  timeout: 5000
})

/*请求拦截*/
httpReq.interceptors.request.use((config:InternalAxiosRequestConfig)=>{
  return config;
},(err:Error)=>{
  return Promise.resolve(err);
})

/*响应拦截*/
httpReq.interceptors.response.use((response:AxiosResponse)=>{
  return response.data;
},(err:Error)=>{
  return Promise.reject(err);
})