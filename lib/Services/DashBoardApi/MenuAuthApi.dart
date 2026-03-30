

import 'dart:convert';
import 'dart:developer';

import 'package:WareSmart/Model/MenuAuthModel/MenuAuthModel.dart';
import 'package:WareSmart/Services/URL/localurl.dart';
import 'package:http/http.dart' as http;
import 'package:WareSmart/constant/constantvalues.dart';

class MenuAuthMasterApi{
  static Future<MenuAuthModel> getdata()async{
    int resCode=500;
    try{
      log("ConstantValues.token::"+ConstantValues.token.toString());
      final response=await http.get(Uri.parse("${Url.MastersApi}Masters/v1/GetMenuMaster"),
      headers: {
         "content-type": "application/json",
            "Authorization": 'bearer ${ConstantValues.token}',
      }
      );
      resCode =response.statusCode;
      log("GetBinMaster::"+response.body.toString());

      if(response.statusCode ==200 ){
        return MenuAuthModel.fromJson(json.decode(response.body), response.statusCode);
      }else{
         return MenuAuthModel.issues(json.decode(response.body), response.statusCode);
      }

    }catch(e){
      log("INWres::"+e.toString());
 return MenuAuthModel.error(e.toString(), resCode);
    }

  }
}
