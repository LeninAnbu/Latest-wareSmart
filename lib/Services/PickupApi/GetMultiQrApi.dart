

import 'dart:convert';
import 'dart:developer';

import 'package:WareSmart/Model/PickupModel/GetMultiQRModel.dart';
import 'package:WareSmart/Services/URL/localurl.dart';
import 'package:http/http.dart' as http;
import 'package:WareSmart/constant/constantvalues.dart';

class GetMultiQRApi{
  static Future<GetMultiQRModel> getdata(String? code)async{
    int resCode=500;
    try{
      log("ConstantValues.token::"+ConstantValues.token.toString());//54-1-10.000000-2
      // --old Waresmart/v1/GetPicslipQRDetailsByLineQR/$code
      final response=await http.post(Uri.parse("${Url.queryApi}Waresmart/v1/GetPicslipQRDetailsByLineQR"),
      headers: {
         "content-type": "application/json",
            "Authorization": 'bearer ${ConstantValues.token}',
      },
      body: jsonEncode({
        "qrCode": "$code"
      })
      
      );
      resCode =response.statusCode;
      log("Pickuprescode::"+response.statusCode.toString());
      log("Pickupres::"+response.body.toString());

      if(response.statusCode ==200 ){
        return 
        GetMultiQRModel.fromJson(json.decode(response.body), response.statusCode);
      }else{
         return 
         GetMultiQRModel.issues(json.decode(response.body), response.statusCode);
      }

    }catch(e){
      log("INWres::"+e.toString());
 return 
 GetMultiQRModel.error(e.toString(), resCode);
    }

  }
}