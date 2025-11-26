class Todomodel {


  String ? id;
  String ?title;

  Todomodel({this.id,this.title});


  Todomodel.fromJson(Map<String,dynamic> json)  {
    id=json["id"];
    title=json["title"];
  }


  Map<String,dynamic> toJson(){

    final Map<String,dynamic> _data=<String,dynamic>{};
     _data["id"]=id;
     _data["title"]=title;
     return _data;

  }
  


}