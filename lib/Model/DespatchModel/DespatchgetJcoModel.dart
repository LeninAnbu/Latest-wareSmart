

import 'dart:convert';

class GetDespatchJcoModel{
DespatchJcoModelheader? desjcoheader;
String? message;
  int? stcode;
  String? exception;
 GetDespatchJcoModel({
  required this.desjcoheader,
  required this.exception,
  required this.message,
  required this.stcode
  
 }); 
 factory GetDespatchJcoModel.fromJson(Map<String,dynamic> jsons,int stcode){
  if(jsons !=null){
    return GetDespatchJcoModel(
      desjcoheader: DespatchJcoModelheader.fromJson(jsons), 
      exception: null, 
      message: "Success", 
      stcode: stcode
      );

  }else{
     return GetDespatchJcoModel(
      desjcoheader: null, 
      exception: null, 
      message: "Fail", 
      stcode: stcode
      );

  }
 }
 factory GetDespatchJcoModel.errors(Map<String,dynamic> exception, int stcode){
   return GetDespatchJcoModel(
      desjcoheader: null, 
      exception: "400 Errors", 
      message: "Fail", 
      stcode: stcode
      );
 }
 factory GetDespatchJcoModel.issues(String exception, int stcode){
   return GetDespatchJcoModel(
      desjcoheader: null, 
      exception: exception, 
      message: "Fail", 
      stcode: stcode
      );
 }

}
class DespatchJcoModelheader{
  List<DespatchJcoModelList>? despatchJcoModelList;
  DespatchJcoModelheader({
    required this.despatchJcoModelList

  });
  factory DespatchJcoModelheader.fromJson(Map<String,dynamic> jsons){
    var list=json.decode(jsons['data']) as List;
    if(list !=null && list.isNotEmpty){
List<DespatchJcoModelList> datalist =list.map((e)=>DespatchJcoModelList.fromJson(e)).toList();

      return DespatchJcoModelheader(despatchJcoModelList: datalist);


    }else{
 return DespatchJcoModelheader(despatchJcoModelList: null);
    }

  }


}
class DespatchJcoModelList{
  int? DocEntry;
  int? TripNumber;
  String? TripDate;
  String? DriverName;
  String? DriverContactNo;
  String? VehicleNo;
  DespatchJcoModelList({
    required this.DocEntry,
    required this.DriverContactNo,
    required this.DriverName,
    required this.TripDate,
    required this.TripNumber,
    required this.VehicleNo


  });
  
factory DespatchJcoModelList.fromJson(Map<String,dynamic> jsons){
  return DespatchJcoModelList(
    DocEntry: jsons['DocEntry']??0, 
    DriverContactNo: jsons['DriverContactNo']??'', 
    DriverName: jsons['DriverName']??'', 
    TripDate: jsons['TripDate']??'', 
    TripNumber: jsons['TripNumber']??0, 
    VehicleNo: jsons['VehicleNo']??''
    );
}

}