

import 'dart:convert';

class GetBinModel {
    String? respType;
    String? respCode;
    String? respDesc;
    List<Datum>? data;
    int?stsCode;
    String? exception;

    GetBinModel({
        this.respType,
        this.respCode,
        this.respDesc,
        this.data,
        this.exception,
        this.stsCode
    });

    factory GetBinModel.fromJson(Map<String, dynamic> json,int code) {
      var list=jsonDecode(json["data"] as String)as List;
    List<Datum> dataList=list.map((e) => Datum.fromJson(e)).toList();
      return      GetBinModel(
        respType: json["respType"],
        respCode: json["respCode"],
        respDesc: json["respDesc"],
        data:dataList,
        exception: null,
        stsCode: code
    );

    }


        factory GetBinModel.exception(String json,int code) {
     
      return      GetBinModel(
        respType:null,
        respCode: null,
        respDesc: null,
        data:null,
        exception: json,
        stsCode: code
    );

    }
    


}

class Datum {
    String? itemCode;
    String? itemName;
    String? brand;
    String? category;
    String? subCategory;
    String? manageBy;
    String? status;
    String? whsCode;
    String? serialBatchCode;
    String? binCode;
    double? binQty;
    dynamic inDate;

    Datum({
        this.itemCode,
        this.itemName,
        this.brand,
        this.category,
        this.subCategory,
        this.manageBy,
        this.status,
        this.whsCode,
        this.serialBatchCode,
        this.binCode,
        this.binQty,
        this.inDate,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        itemCode: json["ItemCode"],
        itemName: json["ItemName"],
        brand: json["Brand"],
        category: json["Category"],
        subCategory: json["SubCategory"],
        manageBy: json["ManageBy"],
        status: json["Status"],
        whsCode: json["WhsCode"],
        serialBatchCode: json["SerialBatchCode"],
        binCode: json["BinCode"],
        binQty: json["BinQty"],
        inDate: json["InDate"],
    );

   Map<String, dynamic> toJson()  {
     Map<String, dynamic>  map={
          "ItemCode": itemCode,
        "ItemName": itemName,
        "Brand": brand,
        "Category": category,
        "SubCategory": subCategory,
        "ManageBy": manageBy,
        "Status": status,
        "WhsCode": whsCode,
        "SerialBatchCode": serialBatchCode,
        "BinCode": binCode,
        "BinQty": binQty,
        "InDate": inDate,
    };
   return map; 
    }

}
