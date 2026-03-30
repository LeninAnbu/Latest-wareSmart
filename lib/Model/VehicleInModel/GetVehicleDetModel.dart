

import 'dart:convert';
import 'dart:developer';

class GetVehicleInModel {
  GetVehicleInheader? getInwByidheader;
  String? message;
  int? stcode;
  String? exception;
  GetVehicleInModel(
      {required this.getInwByidheader,
      required this.stcode,
      required this.message,
      required this.exception});

  factory GetVehicleInModel.fromJson(Map<String, dynamic> jsons, int stcode) {
    log("jsons::"+jsons.toString());
    if (jsons['data'] != null) {
      var list = jsons['data']  as Map<String, dynamic>;
      return GetVehicleInModel(
          getInwByidheader: GetVehicleInheader.fromJson(list),
          stcode: stcode,
          message: "success",
          exception: null);
    } else {
      return GetVehicleInModel(
          getInwByidheader: null,
          stcode: stcode,
          message: "fail",
          exception: null);
    }
  }

  factory GetVehicleInModel.issues(Map<String, dynamic> jsons, int stcode) {
    return GetVehicleInModel(
        getInwByidheader: null,
        stcode: stcode,
        message: jsons["respCode"],
        exception: jsons["respDesc"]);
  }
  factory GetVehicleInModel.error(String? exception, int stcode) {
    return GetVehicleInModel(
        getInwByidheader: null,
        stcode: stcode,
        message: "",
        exception: exception);
  }
}

class GetVehicleInheader {
  List<vehicleInRegister>? VehicleInReg;
  List<vehicleInRegisterItems>? VehicleInRegItems;
  GetVehicleInheader(
      {
      
      required this.VehicleInRegItems,
      required this.VehicleInReg,});
  factory GetVehicleInheader.fromJson(Map<String, dynamic> jsons) {
    log("jsons::"+jsons.toString());
    if (jsons['vehicleInRegister'] != null && jsons['vehicleInRegisterItems'] != null) {
      var list = json.decode(jsons['vehicleInRegister'])  as List;
      var list2 =json.decode(jsons['vehicleInRegisterItems'])  as List;
    
    List<vehicleInRegister> datalist =
          list.map((data) => vehicleInRegister.fromJson(data)).toList();
      List<vehicleInRegisterItems> datalist2 =
          list2.map((data) => vehicleInRegisterItems.fromJson(data)).toList();
          
        return GetVehicleInheader(
            VehicleInReg: datalist,
            VehicleInRegItems: datalist2,);
      
    
      
    
    } else {
      return GetVehicleInheader(
          VehicleInReg: null, VehicleInRegItems: null,);
    }
  }
}
class vehicleInRegister{
  int? DocEntry;
  String? VehicleImgUrl;
  String? VehicleNo;
  int? Purpose;
  String? FromParty;
  String? DocRef;
  String? Remarks;
  int? Status;
  int? CreatedBy;
  int? UpdatedBy;
  String? CreatedDateTime;
  String? UpdatedDateTime;
  String? DriverName;
  String? DriverMobile;
  String? StartingKM;
  String? StartingKMUrl;


  vehicleInRegister({
    required this.DriverName,
    required this.DriverMobile,
    required this.StartingKM,
    required this.StartingKMUrl,
    required this.CreatedBy,
    required this.CreatedDateTime,
    required this.DocEntry,
    required this.DocRef,
    required this.FromParty,
    required this.Purpose,
    required this.Remarks,
    required this.Status,
    required this.UpdatedBy,
    required this.UpdatedDateTime,
    required this.VehicleImgUrl,
    required this.VehicleNo

  });
  factory vehicleInRegister.fromJson(Map<String,dynamic> jsons){
    return vehicleInRegister(
      DriverName: jsons['DriverName']??'', 
      DriverMobile: jsons['DriverMobile']??'', 
      StartingKM: jsons['StartingKM']??'', 
      StartingKMUrl: jsons['StartingKMUrl']??'', 
      CreatedBy: jsons['CreatedBy']??0, 
      CreatedDateTime: jsons['CreatedDateTime']??'', 
      DocEntry: jsons['DocEntry']??0, 
      DocRef: jsons['DocRef']??'', 
      FromParty: jsons['FromParty']??'', 
      Purpose: jsons['Purpose']??0, 
      Remarks: jsons['Remarks']??'', 
      Status: jsons['Status']??0, 
      UpdatedBy: jsons['UpdatedBy']??0, 
      UpdatedDateTime: jsons['UpdatedDateTime']??'', 
      VehicleImgUrl: jsons['VehicleImgUrl']??'', 
      VehicleNo: jsons['VehicleNo']??'',
      );
  }

}
class vehicleInRegisterItems{
  int? DocEntry;
  String? Veh_RegEntry;
  String? AttachUrl;
  int? CreatedBy;
  int? UpdatedBy;
  String? UpdatedDateTime;
  String? CreatedDateTime;
  vehicleInRegisterItems({
    required this.AttachUrl,
    required this.CreatedBy,
    required this.CreatedDateTime,
    required this.DocEntry,
    required this.UpdatedBy,
    required this.UpdatedDateTime,
    required this.Veh_RegEntry

  });
  factory vehicleInRegisterItems.fromJson(Map<String,dynamic> jsons){
    return vehicleInRegisterItems(
      AttachUrl: jsons['AttachUrl']??"", 
      CreatedBy: jsons['CreatedBy']??0, 
      CreatedDateTime: jsons['CreatedDateTime']??"", 
      DocEntry: jsons['DocEntry']??0, 
      UpdatedBy: jsons['UpdatedBy']??0, 
      UpdatedDateTime: jsons['UpdatedDateTime']??"", 
      Veh_RegEntry: jsons['Veh_RegEntry']??""
      );
  }
}