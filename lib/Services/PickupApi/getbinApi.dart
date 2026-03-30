import 'dart:convert';
import 'dart:developer';
import 'package:WareSmart/Services/URL/localurl.dart';
import 'package:WareSmart/constant/constantvalues.dart';
import 'package:http/http.dart' as http;

import 'package:WareSmart/Model/PickupModel/GetBinModel.dart';

class Getbinapi {
  static Future<GetBinModel> getdata(String? itemcode,String itemcode222)async{
    int resCode=500;
    try{
      log("GetBinModel.token::${itemcode}::"+ConstantValues.token.toString());//54-1-10.000000-2
      // old ${Url.queryApi}WareSmart/v1/GetPicslipQRDetails/$code
      final response=await http.post(Uri.parse("${Url.queryApi}Waresmart/v1/GetSerialNumberBinStock"),
      headers: {
         "content-type": "application/json",
            "Authorization": 'bearer ${ConstantValues.token}',
      },
      body: jsonEncode({
         "itemCode": "$itemcode222",
  "serialBatch": "$itemcode",
  "binCode": "all",
  "whsCode": "${ConstantValues.Whsecode}",
  "brand": "all"
      })
      );
      resCode =response.statusCode;
      log("GetBinModel::"+response.statusCode.toString());
      log("GetBinModel::"+response.body.toString());

      if(response.statusCode ==200 ){
        return 
        GetBinModel.fromJson(json.decode(response.body), response.statusCode);
      }else{
         return 
         GetBinModel.fromJson(json.decode(response.body), response.statusCode);
      }

    }catch(e){
      log("GetBinModel::"+e.toString());
 return 
 GetBinModel.exception(e.toString(), resCode);
    }

  }

}