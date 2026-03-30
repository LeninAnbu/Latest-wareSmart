import 'package:WareSmart/Services/URL/localurl.dart';
import 'package:WareSmart/constant/constantvalues.dart';
import 'package:http/http.dart' as http;

import 'dart:convert';
import 'dart:developer';

class VehicleInSaveApi {
  static Future<VehicleInsavePostModel> getData(
      List<SendReqdata> reqdata) async {
    int resCode = 500;
    log("${ConstantValues.token}::::::${Url.queryApi}Waresmart/v1/AddVehicleInRegister};;;" + jsonEncode(reqdata.map((e) => e.toJson()).toList()));
    try {
      final response = await http.post(
          Uri.parse('${Url.queryApi}Waresmart/v1/AddVehicleInRegister'),
          headers: {
            "content-type": "application/json",
            "Authorization": 'bearer ' + ConstantValues.token,
          },
          body: jsonEncode(reqdata.map((e) => e.toJson()).toList()));

      resCode = response.statusCode;
      print(response.statusCode.toString());
      print("Post Enq ResponceINWARD::" + response.body.toString());
      // print("Post Enq Stcode::" + response.statusCode.toString());
      if (response.statusCode >= 200 && response.statusCode <= 210) {
        return VehicleInsavePostModel.fromJson(
            json.decode(response.body), response.statusCode);
        // return resCode;
      } else if (response.statusCode >= 400 && response.statusCode <= 410) {
        //return resCode;
        print("Error: ${json.decode(response.body)}");
        return VehicleInsavePostModel.issues(
            json.decode(response.body), resCode);
      } else {
        return VehicleInsavePostModel.issues(
            json.decode(response.body), resCode);
      }
    } catch (e) {
      log("Exception3333: " + e.toString());

      return VehicleInsavePostModel.error(e.toString(), resCode);
    }
  }
}

class SendReqdata {
  int? docentry;
  String? vehicleImgUrl;
  String? vehicleNo;
  int? purpose;
  String? fromParty;
  String? docRef;
  String? remarks;
  int? status;
  String? driverName;
  String? driverMobile;
  String? startingKM;
  String? startingKMUrl;
  List<Attachments> attachment;
  SendReqdata(
      {required this.docentry,
      required this.driverName,
      required this.driverMobile,
      required this.startingKM,
      required this.startingKMUrl,
      required this.attachment,
      required this.docRef,
      required this.fromParty,
      required this.purpose,
      required this.remarks,
      required this.status,
      required this.vehicleImgUrl,
      required this.vehicleNo});
  Map<String, dynamic> toJson() {
    Map<String, dynamic> map = {
      "docEntry": docentry,
      "WhsCode": ConstantValues.Whsecode,
      "vehicleImgUrl": vehicleImgUrl,
      "vehicleNo": vehicleNo,
      "purpose": purpose,
      "fromParty": fromParty == null ? "" : fromParty,
      "docRef": docRef == null ? "" : docRef,
      "remarks": remarks,
      "driverName": driverName == null ? "" : driverName,
      "driverMobile": driverMobile == null ? "" : "$driverMobile",
      "startingKM": startingKM == null ? "" : "$startingKM",
      "startingKMUrl": startingKMUrl == null ? "" : "$startingKMUrl",
      "status": 0,
      "attachments": attachment.map((e) => e.toJson()).toList()
    };
    return map;
  }
}

class Attachments {
  String? veh_RegEntry;
  String? attachUrl;
  Attachments({required this.attachUrl, required this.veh_RegEntry});
  Map<String, dynamic> toJson() {
    Map<String, dynamic> map = {
      // "veh_RegEntry": veh_RegEntry,
      "attachUrl": attachUrl
    };
    return map;
  }
}

class VehicleInsavePostModel {
  String? message;
  int? stcode;
  String? exception;
  VehicleInsavePostModel(
      {
      // required this.inwardsaveheader,
      required this.stcode,
      required this.message,
      required this.exception});

  factory VehicleInsavePostModel.fromJson(
      Map<String, dynamic> jsons, int stcode) {
    if (jsons != null) {
      //  var list = json.decode(jsons['data']) as List;
      return VehicleInsavePostModel(

          // inwardsaveheader: null,
          stcode: stcode,
          message: jsons["respCode"],
          exception: jsons["respDesc"]);
    } else {
      return VehicleInsavePostModel(
          // inwardsaveheader: null,
          stcode: stcode,
          message: "fail",
          exception: null);
    }
  }

  factory VehicleInsavePostModel.issues(
      Map<String, dynamic> jsons, int stcode) {
    return VehicleInsavePostModel(
        // inwardsaveheader: null,
        stcode: stcode,
        message: jsons["respCode"],
        exception: jsons["respDesc"]);
  }
  factory VehicleInsavePostModel.error(String? exception, int stcode) {
    return VehicleInsavePostModel(
        // inwardsaveheader: null,
        stcode: stcode,
        message: "",
        exception: exception);
  }
}
