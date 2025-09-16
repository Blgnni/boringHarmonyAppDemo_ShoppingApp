@Entry
@Component
export  struct SearchBth{
  build() {
    Row(){
      Search({placeholder:"点击前往搜索"})
        .placeholderFont({size:10})
        .borderRadius(0)
    }
  }
}