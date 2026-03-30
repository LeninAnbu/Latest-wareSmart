import 'dart:convert';
import 'dart:developer';
import 'package:WareSmart/Model/PickupModel/GetFranciseModel.dart';
import 'package:WareSmart/Services/URL/localurl.dart';
import 'package:WareSmart/constant/constantvalues.dart';
import 'package:http/http.dart' as http;

class Getfranciseapi {
  static Future<FranciseHeader> getdata() async {
    int resCode = 500;
    try {
      log("::${ConstantValues.token}::message::${Url.queryApi}Waresmart/v1/Get_PickSlipDetlsForFranchise?whscode=${ConstantValues.Whsecode}");
      final response = await http.get(
          Uri.parse(
              "${Url.queryApi}Waresmart/v1/Get_PickSlipDetlsForFranchise?whscode=${ConstantValues.Whsecode}"),
          headers: {"Authorization": "Bearer ${ConstantValues.token}"});
      log("messageresponce code" + response.statusCode.toString());
      // log("messageresponce code" + response.body.toString());

      if (response.statusCode == 200) {
        return FranciseHeader.fromJson(json.decode(response.body), response.statusCode);
      } else {
        return FranciseHeader.exception(json.decode(response.body), response.statusCode);
      }
    } catch (e) {
      log("messagenewwww::" + e.toString());
     return FranciseHeader.issues(e.toString(), resCode);
    }
  }
}
