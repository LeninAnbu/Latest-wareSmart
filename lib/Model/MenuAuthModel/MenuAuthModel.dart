


import 'dart:convert';

class MenuAuthModel{
  
MenuAuthheader? menuAuthheader;
String? message;
  int? stcode;
  String? exception;
  MenuAuthModel({
    required this.menuAuthheader,
    required this.stcode,
    required this.message,
    required this.exception

  });

  factory MenuAuthModel.fromJson(Map<String,dynamic>json,int stcode){
   
   if(json !=null){
    return MenuAuthModel(
  menuAuthheader: MenuAuthheader.fromJson(json), 
  stcode: stcode, 
  message: "success", 
  exception: null
  );
   }else{
   return MenuAuthModel(
  menuAuthheader: null, 
  stcode: stcode, 
  message: "fail", 
  exception: null
  );
   }
   
  }

  factory MenuAuthModel.issues(Map<String,dynamic> jsons, int stcode){
 return MenuAuthModel(
  menuAuthheader: null, 
  stcode: stcode, 
  message: jsons["respCode"], 
  exception: jsons["respDesc"]
  );
  }
  factory MenuAuthModel.error(String? exception,int stcode){
   return MenuAuthModel(
  menuAuthheader: null, 
  stcode: stcode, 
  message: "", 
  exception: exception
  ); 
  }
}

class MenuAuthheader{
  List<MenuAuthdetlist>? itemlist;
MenuAuthheader({
required this.itemlist
});
factory MenuAuthheader.fromJson(Map<String,dynamic> jsons){
  if(jsons['data'] !=null){
    var list=json.decode(jsons['data']) as List;
    List<MenuAuthdetlist> datalist=list.map((data)=>MenuAuthdetlist.fromJson(data)).toList();
    return MenuAuthheader(
      itemlist: datalist
      );
  }else{
     return MenuAuthheader(
      itemlist: null
      );
  }

}
}
class MenuAuthdetlist{
  int? Id;
  int? ParentId;
  String? Operation;
  bool? status;
  MenuAuthdetlist({
    required this.Id,
    required this.Operation,
    required this.ParentId,
    required this.status

  });
  factory MenuAuthdetlist.fromJson(Map<String,dynamic> jsons){
    return MenuAuthdetlist(
      Id: jsons['Id']??0, 
      Operation: jsons['Operation']??"", 
      ParentId: jsons['ParentId']??0, 
      status: jsons['Status']??false
      );
  }
}