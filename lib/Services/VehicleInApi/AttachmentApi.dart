
import 'package:WareSmart/Services/URL/localurl.dart';
import 'package:WareSmart/constant/constantvalues.dart';
import 'package:http/http.dart' as http;
// ignore_for_file: unused_local_variable, prefer_interpolation_to_compose_strings

import 'dart:developer';
// import 'package:dio/dio.dart';

class AttachmentApiApi {
  static Future<String> getData(String filename) async {
    int resCode = 500;
   

    try {
  var url = Uri.parse(Url.MastersApi +
          'Masters/v1/UploadMedia?filename=${filename.split('/').last}');
      print("url: ${url}");
      var request = http.MultipartRequest('POST', url);
      

      var file = await http.MultipartFile.fromPath(
        'formFile',
        "${filename}",
        filename: '${filename.split('/').last}',
      );
      log("aaa::"+filename.toString());
      request.files.add(file);
      var headers = {
        'Authorization': 'bearer ${ConstantValues.token}',
      
        "content-type": "application/json",
      };
      request.headers.addAll(headers);
      var response = await request.send();
      log("SSS"+response.statusCode.toString());
      
        var resposbody = await response.stream.bytesToString();
         log("file ${resposbody.toString()} parames::" +
            response.statusCode.toString());
      if (response.statusCode >= 200 && response.statusCode <= 210) {
        // log("palss");
       

        return resposbody.toString();
      } else {
        return "No Data Found..!!";
      }
    } catch (e) {
      log("eerrorattachments::"+e.toString());
      return "No Data Found..!!";
    }
  }
}
