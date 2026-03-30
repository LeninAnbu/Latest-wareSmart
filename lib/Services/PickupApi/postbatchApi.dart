import 'dart:convert';
import 'dart:developer';
import 'package:WareSmart/Model/PickupModel/postpickupModel.dart';
import 'package:WareSmart/Services/URL/localurl.dart';
import 'package:WareSmart/constant/constantvalues.dart';
import 'package:http/http.dart' as http;

class Postbatchapi {

  static Future<PostPickupModel> getData( List<PostBatchModel> batch,String diviceId  ) async {
    int resCode = 500;
    
    try {
      log("PostBatchModel::"+'${Url.queryApi}Waresmart/v1/PickSlipQRAllocationforBatch?devicecode=$diviceId');
    log("PostBatchModelSaveApi::"+jsonEncode(
           batch.map((e) => e.toJson()).toList()
          ));
          log("PostBatchModelMfgDate::"+ConstantValues.token);
      final response = await http.post(
          Uri.parse('${Url.queryApi}Waresmart/v1/PickSlipQRAllocationforBatch?devicecode=$diviceId'),
          headers: {
            "content-type": "application/json",
            "Authorization": 'bearer ' + ConstantValues.token,
           
          },
          body: jsonEncode(
           batch.map((e) => e.toJson()).toList()
          ));
      
  

      resCode = response.statusCode;
      print(response.statusCode.toString());
      print("Post PostBatchModel::" + response.body.toString());
     
      if (response.statusCode ==200) {
        return 
        PostPickupModel.fromJson(
            json.decode(response.body), response.statusCode);
        
      }  else {
        return 
        PostPickupModel.fromJson(json.decode(response.body), resCode);
      }
    } catch (e) {
      log("PostBatchModelException3333: " + e.toString());
     
      return 
      PostPickupModel.error(e.toString(), resCode);
    }
  }
}

class PostBatchModel{
  String?whsCode;
  String?qrCode;
  String?serialBatch;
  double?serialBatchQty;
  String?binCode;
  PostBatchModel({
 required this.binCode,
 required this.qrCode,
 required this.serialBatch,
 required this.serialBatchQty,
required this.whsCode

  });

  Map<String,dynamic>toJson(){
    Map<String,dynamic>map={
      "whsCode":"$whsCode",
      "qrCode":"$qrCode", 
      "serialBatch":"$serialBatch",
      "serialBatchQty":"$serialBatchQty",
      "binCode":"$binCode"

    };
    return map;  
  }

}