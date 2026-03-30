

import 'dart:convert';
import 'dart:developer';

import 'package:WareSmart/Model/VehicleInModel/GetVehicleDetModel.dart';
import 'package:WareSmart/Services/URL/localurl.dart';
import 'package:WareSmart/constant/config.dart';
import 'package:http/http.dart' as http;
import 'package:WareSmart/constant/constantvalues.dart';

class GetVehicleInApi{
  static Future<GetVehicleInModel> getdata(String fromdate,String todate,)async{
    int resCode=500;
    try{
      log("${Url.queryApi}Waresmart/v1/GetVehicleInRegister?DocEntry=&fromdate=${fromdate}&todate=${todate}::ConstantValues.token::"+ConstantValues.token.toString());
      // --old ${Url.queryApi}WareSmart/v1/GetInwardById?DocEntry=$docentry
      final response=await http.get(Uri.parse("${Url.queryApi}Waresmart/v1/GetVehicleInRegister?DocEntry=&fromdate=${fromdate}&todate=${todate}"),
      headers: {
         "content-type": "application/json",
            "Authorization": 'bearer ${ConstantValues.token}',
      }
      );
      resCode =response.statusCode;
      log("rescode::"+response.statusCode.toString());
      log("INWresbyid::"+response.body.toString());

      if(response.statusCode ==200 ){
        return GetVehicleInModel.fromJson(json.decode(response.body), response.statusCode);
      }else{
         return GetVehicleInModel.issues(json.decode(response.body), response.statusCode);
      }

    }catch(e){
      log("exception::"+e.toString());
 return GetVehicleInModel.error(e.toString(), resCode);
    }

  }
}