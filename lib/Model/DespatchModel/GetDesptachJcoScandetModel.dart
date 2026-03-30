import 'dart:convert';

class GetDespatchJcoscanModel {
  DespatchJcoScanModelheader? desjcoheader;
  String? message;
  int? stcode;
  String? exception;
  GetDespatchJcoscanModel(
      {required this.desjcoheader,
      required this.exception,
      required this.message,
      required this.stcode});
  factory GetDespatchJcoscanModel.fromJson(
      Map<String, dynamic> jsons, int stcode) {
    if (jsons != null) {
      return GetDespatchJcoscanModel(
          desjcoheader: DespatchJcoScanModelheader.fromJson(jsons),
          exception: null,
          message: "Success",
          stcode: stcode);
    } else {
      return GetDespatchJcoscanModel(
          desjcoheader: null, exception: null, message: "Fail", stcode: stcode);
    }
  }
  factory GetDespatchJcoscanModel.errors(
      Map<String, dynamic> exception, int stcode) {
    return GetDespatchJcoscanModel(
        desjcoheader: null,
        exception: "400 Errors",
        message: "Fail",
        stcode: stcode);
  }
  factory GetDespatchJcoscanModel.issues(String exception, int stcode) {
    return GetDespatchJcoscanModel(
        desjcoheader: null,
        exception: exception,
        message: "Fail",
        stcode: stcode);
  }
}

class DespatchJcoScanModelheader {
  List<DespatchJcoScanModelList>? despatchJcoScanModelList;
  DespatchJcoScanModelheader({required this.despatchJcoScanModelList});
  factory DespatchJcoScanModelheader.fromJson(Map<String, dynamic> jsons) {
    var list = json.decode(jsons['data']) as List;
    if (list != null && list.isNotEmpty) {
      List<DespatchJcoScanModelList> datalist =
          list.map((e) => DespatchJcoScanModelList.fromJson(e)).toList();

      return DespatchJcoScanModelheader(despatchJcoScanModelList: datalist);
    } else {
      return DespatchJcoScanModelheader(despatchJcoScanModelList: null);
    }
  }
}

class DespatchJcoScanModelList {
  int? TripNumber;
  String? TripDate;
  String? DriverName;
  String? DriverContactNo;
  String? VehicleNo;
  String? ItemCode;
  String? ItemDescription;
  String? SerialNo;
  String? QRCode;
  bool? isdone;
  DespatchJcoScanModelList(
      {required this.DriverContactNo,
      required this.DriverName,
      required this.TripDate,
      required this.TripNumber,
      required this.VehicleNo,
      required this.ItemCode,
      required this.ItemDescription,
      required this.QRCode,
      this.isdone,
      required this.SerialNo});

  factory DespatchJcoScanModelList.fromJson(Map<String, dynamic> jsons) {
    return DespatchJcoScanModelList(
      DriverContactNo: jsons['DriverContactNo'] ?? '',
      DriverName: jsons['DriverName'] ?? '',
      TripDate: jsons['TripDate'] ?? '',
      TripNumber: jsons['TripNumber'] ?? 0,
      isdone:false,
      VehicleNo: jsons['VehicleNo'] ?? '',
      ItemCode: jsons['ItemCode'] ?? '',
      ItemDescription: jsons['ItemDescription'] ?? '',
      QRCode: jsons['QRCode'] ?? '',
      SerialNo: jsons['SerialNo'] ?? '',
    );
  }
}
