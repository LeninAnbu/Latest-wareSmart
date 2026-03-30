

import 'dart:convert';
import 'dart:developer';

import 'package:WareSmart/Model/DespatchModel/DespatchgetJcoModel.dart';
import 'package:WareSmart/Model/DespatchModel/GetDesptachJcoScandetModel.dart';
import 'package:WareSmart/Services/URL/localurl.dart';
import 'package:WareSmart/constant/constantvalues.dart';
import 'package:http/http.dart' as http;

class GetdesptchjcoscandetApi {
  static Future<GetDespatchJcoscanModel> getdata(int docentry) async {
    try {
      final response = await http.get(
          Uri.parse("${Url.queryApi}Waresmart/v1/GetPendingDespatchItem?docentry=$docentry"),
          headers: {"Authorization": "bearer ${ConstantValues.token}"});

      log("messageerror::" + response.statusCode.toString());
      log("messageerror::" + response.body.toString());
      if (response.statusCode == 200) {
        return GetDespatchJcoscanModel.fromJson(
            json.decode(response.body), response.statusCode);
      } else {
        return GetDespatchJcoscanModel.errors(
            json.decode(response.body), response.statusCode);
      }
    } catch (e) {
      log("messageerror::" + e.toString());
      return GetDespatchJcoscanModel.issues(e.toString(), 500);
    }
  }
}
