// ignore_for_file: prefer_interpolation_to_compose_strings, unnecessary_null_comparison

import 'dart:convert';

class GetUrlModel {
  String? url1;
  String? url2;
  String message;
  bool? status;
  String? exception;
  List<urldata>? urldetails;
  int? stcode;
  GetUrlModel(
      {
        required this.urldetails,
         this.url1,
      required this.url2,
      required this.message,
      required this.status,
      this.exception,
      required this.stcode});
  factory GetUrlModel.fromJson(Map<String,dynamic> jsons, int stcode) {
      print("URL JSON Before Api::" + jsons.toString());
    if (jsons != null && jsons.isNotEmpty) {
      var list1 =json.decode(jsons['data']) as List;
      print("URL JSON After Api::" + jsons.toString());
      // String data = jsonDecode(jsons).toString();
      if(list1.isNotEmpty){
List<urldata> dataList =
          list1.map((data) => urldata.fromJson(data)).toList();
      return GetUrlModel(
        urldetails:dataList,
          url1: "",
          url2: "",
          message: "sucess",
          status: true,
          stcode: stcode,
          exception: null);
      }else{
return GetUrlModel(
        urldetails:null,
          url1: "",
          url2: "",
          message: "sucess",
          status: true,
          stcode: stcode,
          exception: null);
      }
      
    } else {
      return GetUrlModel(
        urldetails:null,
          url1: null,
          url2: null,
          message: "failed",
          status: false,
          stcode: stcode,
          exception: null);
    }
  }
factory GetUrlModel.issue(int rescode,String exp) {
    return GetUrlModel(
       urldetails:null,
      url1: null,
          url2: null,
        message: 'Exception',
        status: null,
        stcode: rescode,
        exception:exp,
    );
  }
  // factory GetUrlModel.error(String jsons, int stcode) {
  //   return GetUrlModel(
  //       url: null,
  //       message: 'Exception',
  //       status: null,
  //       stcode: stcode,
  //       exception: jsons);
  // }
  factory GetUrlModel.error(String jsons, int stcode) {
    return GetUrlModel(
       urldetails:null,
        url1: null,
          url2: null,
        message: 'Catch',
        status: null,
        stcode: stcode,
        exception: jsons);
  }
}
class urldata{
  int? Id;
  int? Customer_Id;
  String? Service;
  String? ServiceUrl;

urldata({
 required this.Customer_Id,
 required this.Id,
 required this.Service,
 required this.ServiceUrl
});
factory urldata.fromJson(Map<String,dynamic> jsons){
  return urldata(
    Customer_Id: jsons['Customer_Id']??'', 
    Id: jsons['Id']??0, 
    Service: jsons['Service']??'', 
    ServiceUrl: jsons['ServiceUrl']??''
    );
}
}