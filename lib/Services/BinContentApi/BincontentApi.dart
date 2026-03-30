import 'dart:convert';
import 'dart:developer';
import 'package:WareSmart/Model/BincontentModel/BincontentModel.dart';
import 'package:WareSmart/Services/URL/localurl.dart';
import 'package:http/http.dart' as http;
import 'package:WareSmart/constant/constantvalues.dart';

class BincontentApi {
  static Future<BincontentModel> getdata(
    String? itemcode,
    String? serialnum,
    String? bincode,
    String? whsecode,
  ) async {
    int resCode = 500;
    try {
      log("${Url.MastersApi}ConstantValues.token::${ConstantValues.token} " +
          "${Url.queryApi}WareSmart/v1/GetSerialNumberBinStock/$itemcode/$serialnum/$bincode/$whsecode");
      //54-1-10.000000-2
      // old ${Url.queryApi}WareSmart/v1/GetSerialNumberBinStock/$itemcode/$serialnum/$bincode/$whsecode/All
      final response = await http.post(
          Uri.parse(
              "${Url.queryApi}Waresmart/v1/GetSerialNumberBinStock"),
          headers: {
            "content-type": "application/json",
            "Authorization": 'bearer ${ConstantValues.token}',
          },
          body: jsonEncode({
            "itemCode": "$itemcode",
            "serialBatch": "$serialnum",
            "binCode": "$bincode",
            "whsCode": "$whsecode",
            "brand": "All"
          }));
 log("Pickuprescodenew::" +  jsonEncode({
            "itemCode": "$itemcode",
            "serialBatch": "$serialnum",
            "binCode": "$bincode",
            "whsCode": "$whsecode",
            "brand": "All"
          }).toString());
      resCode = response.statusCode;
      log("Pickuprescode::" + response.statusCode.toString());
      log("Pickupres::" + response.body.toString());

      if (response.statusCode == 200) {
        return BincontentModel.fromJson(
            json.decode(response.body), response.statusCode);
      } else {
        return BincontentModel.issues(
            json.decode(response.body), response.statusCode);
      }
    } catch (e) {
      log("INWres::" + e.toString());
      return BincontentModel.error(e.toString(), resCode);
    }
  }
}
