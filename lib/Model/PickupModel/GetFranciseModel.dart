import 'dart:convert';
import 'dart:developer';

class FranciseHeader{
 Francisesublist? headclass;
  int? stcode;
  String? exception;
  String? rescode;
  FranciseHeader({
    required this.exception,
    required this.headclass,
    required this.rescode,
    required this.stcode

  });
  factory FranciseHeader.fromJson(Map<String,dynamic> jsons,int stcode){
   if(jsons !=null){
    var list1 = json.decode(jsons['data'] as String) as Map<String,dynamic>;
    return FranciseHeader(
      exception: null, 
      headclass:Francisesublist.fromJson(list1) , 
      rescode: jsons['respCode'], 
      stcode: stcode
      );
   }else{
      return FranciseHeader(
      exception: null, 
        headclass:null , 
      rescode: jsons['respCode'], 
      stcode: stcode
      );
   }
   
  }
   factory FranciseHeader.exception(Map<String,dynamic> jsons,int stcode){
  return FranciseHeader(
      exception: jsons['respDesc'], 
        headclass:null , 
      rescode: jsons['respCode'], 
      stcode: stcode
      );
   }
   factory FranciseHeader.issues(String jsons,int stcode){
  return FranciseHeader(
      exception: jsons, 
        headclass:null , 
      rescode: '', 
      stcode: stcode
      );
   }



}
class Francisesublist{
   List<HeaderDetails>? header;
  List<LineDetails>? lines;
  Francisesublist({
    required this.header,
    required this.lines

  });
  factory Francisesublist.fromJson(Map<String,dynamic> jsons){
    // log("jsonsjsons::"+jsons.toString());
    if(jsons['Head'] !=null && jsons['Line'] !=null){
      var list=jsons['Head'] as List;
      var list2 =jsons['Line'] as List;
      if(list.isNotEmpty && list2.isNotEmpty){
          List<HeaderDetails> datalist =list.map((e)=>HeaderDetails.fromJson(e)).toList();
      List<LineDetails> datalist2 =list2.map((e)=>LineDetails.fromJson(e)).toList();
 return Francisesublist(
      header: datalist, 
      lines: datalist2
      );
      }else if(list.isNotEmpty && list2.isEmpty){
          List<HeaderDetails> datalist =list.map((e)=>HeaderDetails.fromJson(e)).toList();
 return Francisesublist(
      header: datalist, 
      lines: null
      );
      }else if(list.isEmpty && list2.isNotEmpty){
          List<LineDetails> datalist2 =list2.map((e)=>LineDetails.fromJson(e)).toList();
 return Francisesublist(
      header: null, 
      lines: datalist2
      );
      }else{
        return Francisesublist(
      header: null, 
      lines: null
      );
      }
    

    }else{
 return Francisesublist(
      header: null, 
      lines: null
      );
    }
   
  }
}

class HeaderDetails{
  int? DocEntry;
  int? DocNumber;
  String? OrderNum;
  String? DocDate;
  String? DeliveryDueDate;
  String? CustomerCode;
  String? CustomerName;
  HeaderDetails({
    required this.CustomerCode,
    required this.CustomerName,
    required this.DeliveryDueDate,
    required this.DocDate,
    required this.DocEntry,
    required this.DocNumber,
    required this.OrderNum

  });
factory HeaderDetails.fromJson(Map<String,dynamic> jsons){
  return HeaderDetails(
    CustomerCode: jsons['CustomerCode']??'', 
    CustomerName: jsons['CustomerName']??'', 
    DeliveryDueDate: jsons['DeliveryDueDate']??'', 
    DocDate: jsons['DocDate']??'', 
    DocEntry: jsons['DocEntry']??0, 
    DocNumber: jsons['DocNumber']??0, 
    OrderNum: jsons['OrderNum']??''
    );
}
}
class LineDetails{
  int? DocEntry;
  int? DocNumber;
  String? OrderNum;
  String? DocDate;
  String? DeliveryDueDate;
  String? CustomerCode;
  String? CustomerName;
  String? CustomerMobile;
  String? DeliveryTo;
  String? Del_Address1;
  String? Del_Address2;
  String? Del_Address3;
  String? Del_Area;
  String? Del_City;
  String? Del_District;
  String? Del_State;
  String? Del_Country;
  String? StoreCode;
  String? WhsCode;
  String? OrderStatus;
  String? ItemCode;
  String? ItemName;
  String? Brand;
  String? Category;
  String? SubCategory;
  double? Total_Line_Order_Qty;
  String? QRCode;
  String? Pref_BatchSerial;
  String? IsReserved;
  String? IsPickSlipGenerated;
  String? IsAllocated;
  String? Allocated_TimeStamp;
  String? SerialBatch;
  String? BinCode;
  int? isInvoiced;
  String? InvoiceDate;
  String? InvoiceNo;
  double? InvoiceTotal;
  String? InvoiceURL1;
  int? isDispatched;
  String? DispatchedDateTime;
  String? DispatchNo;
  String? VehicleNo;
  String? DriverName;
  int? isDelivered;
  String? DeliveryNo;
  String? DeliveryDate;
  String? DeliveryURL1;
  String? Delivery_Pic1;
  String? IsDeliveryReturned;
  String? DeliveryReturnedDateTime;
  String? DeliveryReturnReason;
  String? ManageBy;

  LineDetails({
    required this.Allocated_TimeStamp,
    required this.BinCode,
    required this.Brand,
    required this.Category,
    required this.CustomerCode,
    required this.CustomerMobile,
    required this.CustomerName,
    required this.Del_Address1,
    required this.Del_Address2,
    required this.Del_Address3,
    required this.Del_Area,
    required this.Del_City,
    required this.Del_Country,
    required this.Del_District,
    required this.Del_State,
    required this.DeliveryDate,
    required this.DeliveryDueDate,
    required this.DeliveryNo,
    required this.DeliveryReturnReason,
    required this.DeliveryReturnedDateTime,
    required this.DeliveryTo,
    required this.DeliveryURL1,
    required this.Delivery_Pic1,
    required this.DispatchNo,
    required this.DispatchedDateTime,
    required this.DocDate,
    required this.DocEntry,
    required this.DocNumber,
    required this.DriverName,
    required this.InvoiceDate,
    required this.InvoiceNo,
    required this.InvoiceTotal,
    required this.InvoiceURL1,
    required this.IsAllocated,
    required this.IsDeliveryReturned,
    required this.IsPickSlipGenerated,
    required this.IsReserved,
    required this.ItemCode,
    required this.ItemName,
    required this.ManageBy,
    required this.OrderNum,
    required this.OrderStatus,
    required this.Pref_BatchSerial,
    required this.QRCode,
    required this.SerialBatch,
    required this.StoreCode,
    required this.SubCategory,
    required this.Total_Line_Order_Qty,
    required this.VehicleNo,
    required this.WhsCode,
    required this.isDelivered,
    required this.isDispatched,
    required this.isInvoiced

  });
  factory LineDetails.fromJson(Map<String,dynamic> jsons){
    return LineDetails(
      Allocated_TimeStamp: jsons['Allocated_TimeStamp']??'', 
      BinCode: jsons['BinCode']??'', 
      Brand: jsons['Brand']??'', 
      Category: jsons['Category']??'', 
      CustomerCode: jsons['CustomerCode']??'', 
      CustomerMobile: jsons['CustomerMobile']??'', 
      CustomerName: jsons['CustomerName']??'', 
      Del_Address1: jsons['Del_Address1']??'', 
      Del_Address2: jsons['Del_Address2']??'', 
      Del_Address3: jsons['Del_Address3']??'', 
      Del_Area: jsons['Del_Area']??'', 
      Del_City: jsons['Del_City']??'', 
      Del_Country: jsons['Del_Country']??'', 
      Del_District: jsons['Del_District']??'', 
      Del_State: jsons['Del_State']??'', 
      DeliveryDate: jsons['DeliveryDate']??'', 
      DeliveryDueDate: jsons['DeliveryDueDate']??'', 
      DeliveryNo: jsons['DeliveryNo']??'', 
      DeliveryReturnReason: jsons['DeliveryReturnReason']??'', 
      DeliveryReturnedDateTime: jsons['DeliveryReturnedDateTime']??'', 
      DeliveryTo: jsons['DeliveryTo']??'', 
      DeliveryURL1: jsons['DeliveryURL1']??'', 
      Delivery_Pic1: jsons['Delivery_Pic1']??'', 
      DispatchNo: jsons['DispatchNo']??'', 
      DispatchedDateTime: jsons['DispatchedDateTime']??'', 
      DocDate: jsons['DocDate']??'', 
      DocEntry: jsons['DocEntry']??0, 
      DocNumber: jsons['DocNumber']??0, 
      DriverName: jsons['DriverName']??'', 
      InvoiceDate: jsons['InvoiceDate']??'', 
      InvoiceNo: jsons['InvoiceNo']??'', 
      InvoiceTotal: jsons['InvoiceTotal']??0.0, 
      InvoiceURL1: jsons['InvoiceURL1']??'', 
      IsAllocated: jsons['IsAllocated']??'', 
      IsDeliveryReturned: jsons['IsDeliveryReturned']??'', 
      IsPickSlipGenerated: jsons['IsPickSlipGenerated']??'', 
      IsReserved: jsons['IsReserved']??'', 
      ItemCode: jsons['ItemCode']??'', 
      ItemName: jsons['ItemName']??'', 
      ManageBy: jsons['ManageBy']??'', 
      OrderNum: jsons['OrderNum']??'', 
      OrderStatus: jsons['OrderStatus']??'', 
      Pref_BatchSerial: jsons['Pref_BatchSerial']??'', 
      QRCode: jsons['QRCode']??'', 
      SerialBatch: jsons['SerialBatch']??'', 
      StoreCode: jsons['StoreCode']??'', 
      SubCategory: jsons['SubCategory']??'', 
      Total_Line_Order_Qty: jsons['Total_Line_Order_Qty']??0.0, 
      VehicleNo: jsons['VehicleNo']??'', 
      WhsCode: jsons['WhsCode']??'', 
      isDelivered: jsons['isDelivered']??0, 
      isDispatched: jsons['isDispatched']??0, 
      isInvoiced: jsons['isInvoiced']??0
      );
  }
}