

const String tabledespatch = "despatch";


class Columnsdespatch {
  static const String docEntry = "DocEntry";
  static const String tripNumber = "TripNumber";
  static const String tripDate = "TripDate";
  static const String driverName = "DriverName";
  static const String driverContactNo = "DriverContactNo";
  static const String vehicleNo = "VehicleNo";
  static const String itemCode = "ItemCode";
  static const String itemDescription = "ItemDescription";
  static const String serialNo = "SerialNo";
  static const String qRCode = "QRCode";


}

class Despatchdbmodel {
   int? DocEntry;
  int? tripNumber;
  String? TripDate;
  String? DriverName;
  String? DriverContactNo;
  String? VehicleNo;
  String? itemCode;
  String? itemDescription;
  String? serialNo;
  String? qRCode;



  Despatchdbmodel({
    required this.DocEntry,
    required this.DriverContactNo,
    required this.DriverName,
    required this.TripDate,
    required this.VehicleNo,
    required this.itemCode,
    required this.itemDescription,
    required this.qRCode,
    required this.serialNo,
    required this.tripNumber
  });
  Map<String, Object?> toMap() =>{
    Columnsdespatch.docEntry :DocEntry,
    Columnsdespatch.tripNumber :tripNumber,
    Columnsdespatch.tripDate :TripDate ,
    Columnsdespatch.driverName :DriverName ,
    Columnsdespatch.driverContactNo :DriverContactNo,
    Columnsdespatch.vehicleNo :VehicleNo,
    Columnsdespatch.itemCode :itemCode,
    Columnsdespatch.itemDescription :itemDescription,
    Columnsdespatch.serialNo :serialNo,
    Columnsdespatch.qRCode :qRCode
    
  };
}