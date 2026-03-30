import 'dart:developer';
import 'package:WareSmart/Model/PickupModel/GetBinModel.dart';
import 'package:WareSmart/Model/PickupModel/GetFranciseModel.dart';
import 'package:WareSmart/Model/PickupModel/GetMultiQRModel.dart';
import 'package:WareSmart/Model/PickupModel/GetPickupModel.dart';
import 'package:WareSmart/Services/PickupApi/GetFranciseApi.dart';
import 'package:WareSmart/Services/PickupApi/GetMultiQrApi.dart';
import 'package:WareSmart/Services/PickupApi/getbinApi.dart';
import 'package:WareSmart/Services/PickupApi/getpickupApi.dart';
import 'package:WareSmart/Services/PickupApi/postbatchApi.dart';
import 'package:WareSmart/Services/PickupApi/postpickupApi.dart';
import 'package:WareSmart/constant/Screen.dart';
import 'package:WareSmart/constant/config.dart';
import 'package:WareSmart/constant/constantRoutes.dart';
import 'package:WareSmart/constant/constantvalues.dart';
import 'package:WareSmart/constant/helperfunc.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:just_audio/just_audio.dart';

class PickupController extends ChangeNotifier {
  String? selectedBin;
  List<GlobalKey<FormState>> formkey =
      new List.generate(6, (i) => new GlobalKey<FormState>());
  List<TextEditingController> mycontroller =
      List.generate(50, (i) => TextEditingController());
  bool loading = false;
  bool finalloading = false;
  bool checkserial = false;
  String? scannedCode = '';
  String? SerialscannedCode = '';

  init() {
    clearalldata();
  }

  List<HeaderDetails> headerList = [];
  List<LineDetails> linesList = [];
  List<LineDetails> filterlinesList = [];
  List<HeaderDetails> filterDarlingheaderList = [];
  List<HeaderDetails> filtersupremeheaderList = [];
  List<HeaderDetails> finalfiltersupremeheaderList = [];
  List<HeaderDetails> finalfilterDarlingheaderList = [];

  checkcustomer(List<HeaderDetails> checkheaderList) {
    filterDarlingheaderList.clear();
    filtersupremeheaderList.clear();
    finalfilterDarlingheaderList.clear();
    finalfiltersupremeheaderList.clear();
    notifyListeners();
    for (int i = 0; i < checkheaderList.length; i++) {
      if (checkheaderList[i].CustomerName!.toLowerCase() ==
          'darling tvc electronics') {
        filterDarlingheaderList.add(HeaderDetails(
            CustomerCode: checkheaderList[i].CustomerCode,
            CustomerName: checkheaderList[i].CustomerName,
            DeliveryDueDate: checkheaderList[i].DeliveryDueDate,
            DocDate: checkheaderList[i].DocDate,
            DocEntry: checkheaderList[i].DocEntry,
            DocNumber: checkheaderList[i].DocNumber,
            OrderNum: checkheaderList[i].OrderNum));
        finalfilterDarlingheaderList = filterDarlingheaderList;
      } else if (checkheaderList[i].CustomerName!.toLowerCase() ==
          'supreme parradise') {
        filtersupremeheaderList.add(HeaderDetails(
            CustomerCode: checkheaderList[i].CustomerCode,
            CustomerName: checkheaderList[i].CustomerName,
            DeliveryDueDate: checkheaderList[i].DeliveryDueDate,
            DocDate: checkheaderList[i].DocDate,
            DocEntry: checkheaderList[i].DocEntry,
            DocNumber: checkheaderList[i].DocNumber,
            OrderNum: checkheaderList[i].OrderNum));
        finalfiltersupremeheaderList = filtersupremeheaderList;
      }
    }
  }

  filterserach1(String v) {
      if (v.isNotEmpty) {
 finalfilterDarlingheaderList = filterDarlingheaderList
        .where((e) =>
            (e)
                .DocEntry!
                .toInt()
                .toString()
                .toLowerCase()
                .contains(v.toLowerCase()) ||
            (e)
                .DocNumber!
                .toInt()
                .toString()
                .toLowerCase()
                .contains(v.toLowerCase()) ||
            (e).OrderNum!.toString().toLowerCase().contains(v.toLowerCase()))
        .toList();
      }else if(v.isEmpty){
         finalfilterDarlingheaderList = filterDarlingheaderList;
      notifyListeners();
      }
   
  }

  filterserach2(String v) {
    if (v.isNotEmpty){
finalfiltersupremeheaderList = filtersupremeheaderList
        .where((e) =>
            (e)
                .DocEntry!
                .toInt()
                .toString()
                .toLowerCase()
                .contains(v.toLowerCase()) ||
            (e)
                .DocNumber!
                .toInt()
                .toString()
                .toLowerCase()
                .contains(v.toLowerCase()) ||
            (e).OrderNum!.toString().toLowerCase().contains(v.toLowerCase()))
        .toList();
    }else if(v.isEmpty){
       finalfiltersupremeheaderList = filtersupremeheaderList;
       notifyListeners();
    }
    
  }


  bool? francisesecondloading = false;
  bool? francisgo=false;
  HeaderDetails? headerList22;
  checkselectfrncise() {
    filterlinesList.clear();
    francisesecondloading = true;

    notifyListeners();
    for (int i = 0; i < linesList.length; i++) {
      if (linesList[i].DocEntry == headerList22!.DocEntry) {
        filterlinesList.add(LineDetails(
            Allocated_TimeStamp: linesList[i].Allocated_TimeStamp,
            BinCode: linesList[i].BinCode,
            Brand: linesList[i].Brand,
            Category: linesList[i].Category,
            CustomerCode: linesList[i].CustomerCode,
            CustomerMobile: linesList[i].CustomerMobile,
            CustomerName: linesList[i].CustomerName,
            Del_Address1: linesList[i].Del_Address1,
            Del_Address2: linesList[i].Del_Address2,
            Del_Address3: linesList[i].Del_Address3,
            Del_Area: linesList[i].Del_Area,
            Del_City: linesList[i].Del_City,
            Del_Country: linesList[i].Del_Country,
            Del_District: linesList[i].Del_District,
            Del_State: linesList[i].Del_State,
            DeliveryDate: linesList[i].DeliveryDate,
            DeliveryDueDate: linesList[i].DeliveryDueDate,
            DeliveryNo: linesList[i].DeliveryNo,
            DeliveryReturnReason: linesList[i].DeliveryReturnReason,
            DeliveryReturnedDateTime: linesList[i].DeliveryReturnedDateTime,
            DeliveryTo: linesList[i].DeliveryTo,
            DeliveryURL1: linesList[i].DeliveryURL1,
            Delivery_Pic1: linesList[i].Delivery_Pic1,
            DispatchNo: linesList[i].DispatchNo,
            DispatchedDateTime: linesList[i].DispatchedDateTime,
            DocDate: linesList[i].DocDate,
            DocEntry: linesList[i].DocEntry,
            DocNumber: linesList[i].DocNumber,
            DriverName: linesList[i].DriverName,
            InvoiceDate: linesList[i].InvoiceDate,
            InvoiceNo: linesList[i].InvoiceNo,
            InvoiceTotal: linesList[i].InvoiceTotal,
            InvoiceURL1: linesList[i].InvoiceURL1,
            IsAllocated: linesList[i].IsAllocated,
            IsDeliveryReturned: linesList[i].IsDeliveryReturned,
            IsPickSlipGenerated: linesList[i].IsPickSlipGenerated,
            IsReserved: linesList[i].IsReserved,
            ItemCode: linesList[i].ItemCode,
            ItemName: linesList[i].ItemName,
            ManageBy: linesList[i].ManageBy,
            OrderNum: linesList[i].OrderNum,
            OrderStatus: linesList[i].OrderStatus,
            Pref_BatchSerial: linesList[i].Pref_BatchSerial,
            QRCode: linesList[i].QRCode,
            SerialBatch: linesList[i].SerialBatch,
            StoreCode: linesList[i].StoreCode,
            SubCategory: linesList[i].SubCategory,
            Total_Line_Order_Qty: linesList[i].Total_Line_Order_Qty,
            VehicleNo: linesList[i].VehicleNo,
            WhsCode: linesList[i].WhsCode,
            isDelivered: linesList[i].isDelivered,
            isDispatched: linesList[i].isDispatched,
            isInvoiced: linesList[i].isInvoiced));
      }
    }
    francisesecondloading = false;

    notifyListeners();
  }

  bool? franciseloading = false;
  String? franciseexception = '';
  callfranciseApi() async {
    francisgo=false;
    headerList.clear();
    linesList.clear();
    franciseloading = true;
    notifyListeners();
    await Getfranciseapi.getdata().then((value) {
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        if (value.headclass!.header != null &&
            value.headclass!.header!.isNotEmpty) {
          headerList = value.headclass!.header!;
          linesList = value.headclass!.lines!;
          checkcustomer(headerList);
          franciseloading = false;
          franciseexception = '';
          notifyListeners();
        } else {
          franciseloading = false;
          franciseexception = 'No data..!!';
          notifyListeners();
        }
      } else if (value.stcode! >= 400 && value.stcode! <= 410) {
        franciseloading = false;
        franciseexception = '${value.exception}';
        notifyListeners();
      } else {
        franciseloading = false;
        franciseexception = '${value.exception}';
        notifyListeners();
      }
    });
  }

  String lottie = '';

  checkserialNum(BuildContext context) async {
    log("pickupdetailslist[0].SerialBatch::" +
        pickupdetailslist[0].SerialBatch!.toString());
    if (pickupdetailslist[0].Pref_BatchSerial != null &&
        pickupdetailslist[0].Pref_BatchSerial!.isNotEmpty) {
      if (pickupdetailslist[0].Pref_BatchSerial!.toLowerCase() ==
          SerialscannedCode!.toLowerCase()) {
        final audio = AudioPlayer();
        await audio.stop();
        await audio.setAsset("Asset/Invalid_bin.mp3");
        audio.play();
        mycontroller[1].text = SerialscannedCode!;
        //  disableKeyBoard(context);
        focus1.unfocus();
        notifyListeners();
      } else {
        final audio = AudioPlayer();
        await audio.stop();
        await audio.setAsset("Asset/Invalid_bin.mp3");
        audio.play();
        showdialogtoast(context,
            "Entered serial number is not match with given serial number");
        mycontroller[1].clear();
        notifyListeners();
      }
    } else {
      final audio = AudioPlayer();
      await audio.stop();
      await audio.setAsset("Asset/next_click.mp3");
      audio.play();
      mycontroller[1].text = SerialscannedCode!;
      //  disableKeyBoard(context);
      focus1.unfocus();
      notifyListeners();
    }
  }

  checkserialNumforbatch(BuildContext context) async {
    selectedBin = null;
    log("pickupdetailslist[0].SerialBatch::" +
        pickupdetailslist[0].SerialBatch!.toString());
    if (pickupdetailslist[0].Pref_BatchSerial != null &&
        pickupdetailslist[0].Pref_BatchSerial!.isNotEmpty) {
      fetchbin(context);
      // final audio = AudioPlayer();
      // await audio.stop();
      // await audio.setAsset("Asset/Invalid_bin.mp3");
      // audio.play();
      // mycontroller[1].text = SerialscannedCode!;
      // //  disableKeyBoard(context);
      // focus1.unfocus();
      notifyListeners();
    } else {
      fetchbin(context);
      // final audio = AudioPlayer();
      // await audio.stop();
      // await audio.setAsset("Asset/next_click.mp3");
      // audio.play();
      // mycontroller[1].text = SerialscannedCode!;
      // //  disableKeyBoard(context);
      // focus1.unfocus();
      notifyListeners();
    }
  }

  bool? multiqrenabled = false;
  secondpageclick(BuildContext context, String? qrcode) async {
    mycontroller[1].clear();
    SerialscannedCode = '';
    finalloading = false;
    secondload = true;
    pickupdetailslist.clear();
    mycontroller[1].clear();
    SerialscannedCode = '';
    finalloading = false;
    secondrespose = '';
    // binCodeList.clear();
    binList.clear();
    notifyListeners();
    await GetPickupApi.getdata(qrcode).then((value) async {
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        if (value.pickupheaderheader!.itemlist != null &&
            value.pickupheaderheader!.itemlist!.isNotEmpty) {
          pickupdetailslist = value.pickupheaderheader!.itemlist!;
          disableKeyBoard(context);
          final audio = AudioPlayer();
          await audio.stop();
          await audio.setAsset("Asset/next_click.mp3");
          audio.play();
          // FocusScope.of(context).unfocus();
          multiqrenabled = true;
          Get.toNamed(ConstantRoutes.detailspickup);

          // mycontroller[0].clear();

          secondload = false;
          // notifyListeners();
          // log("pendinglist::" + pickupdetailslist.length.toString());
          // notifyListeners();
        } else if (value.pickupheaderheader!.itemlist == null ||
            value.pickupheaderheader!.itemlist!.isEmpty) {
          secondload = false;
          final audio = AudioPlayer();
          await audio.stop();
          await audio.setAsset("Asset/Invalid_bin.mp3");
          audio.play();
          showdialogtoast(context, "${value.message!}..!!No data Found..!!");
          // mycontroller[0].clear();
          notifyListeners();
        }
      } else if (value.stcode! >= 400 && value.stcode! <= 410) {
        secondload = false;
        showdialogtoast(
            context, "${value.message!}..!!${value.exception!}..!!");
        // mycontroller[0].clear();
        notifyListeners();
      } else {
        if (value.exception!.contains("Network is unreachable")) {
          secondload = false;
          showdialogtoast(context,
              "${value.message!}..!!Network Issue..\nTry again Later..!!");

          notifyListeners();
        } else {
          secondload = false;
          showdialogtoast(
              context, "${value.message!}..!!${value.exception!}..!!");
          notifyListeners();
        }
      }
    });
  }

  List<PickupDetailList> pickupdetailslist = [];
  List<MultiQRList> multiqrlist = [];
  bool? secondload = false;
  String? secondrespose = '';
  onbackclick(BuildContext context) async {
    secondload = true;
    secondrespose = '';
    pickupdetailslist.clear();
    multiqrlist.clear();
    mycontroller[1].clear();
    SerialscannedCode = '';
    finalloading = false;
    loading = false;

    notifyListeners();
    await GetMultiQRApi.getdata(mycontroller[0].text).then((value) async {
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        if (value.pickupheaderheader!.itemlist != null &&
            value.pickupheaderheader!.itemlist!.isNotEmpty) {
          multiqrlist = value.pickupheaderheader!.itemlist!;
          disableKeyBoard(context);
          final audio = AudioPlayer();
          await audio.stop();
          await audio.setAsset("Asset/next_click.mp3");
          audio.play();
          FocusScope.of(context).unfocus();
          // Get.toNamed(ConstantRoutes.mulitiqrpage);

          // mycontroller[0].clear();

          secondload = false;
          notifyListeners();
          log("pendinglist::" + pickupdetailslist.length.toString());
          notifyListeners();
        } else if (value.pickupheaderheader!.itemlist == null ||
            value.pickupheaderheader!.itemlist!.isEmpty) {
          secondload = false;
          final audio = AudioPlayer();
          await audio.stop();
          await audio.setAsset("Asset/Invalid_bin.mp3");
          audio.play();
          showdialogtoast(context, "${value.message!}..!!No data Found..!!");
          // mycontroller[0].clear();
          notifyListeners();
        }
      } else if (value.stcode! >= 400 && value.stcode! <= 410) {
        secondload = false;
        showdialogtoast(
            context, "${value.message!}..!!${value.exception!}..!!");
        // mycontroller[0].clear();
        notifyListeners();
      } else {
        if (value.exception!.contains("Network is unreachable")) {
          secondload = false;
          showdialogtoast(context,
              "${value.message!}..!!Network Issue..\nTry again Later..!!");

          notifyListeners();
        } else {
          secondload = false;
          showdialogtoast(
              context, "${value.message!}..!!${value.exception!}..!!");
          notifyListeners();
        }
      }
    });
  }

  List<Datum> binList = [];
// List<String> binCodeList = [];
  List<GetbinCodeModel> apiBinStockList = [];
  List<GetbinCodeModel> pickedBinList = [];
  checkfinalqty() {
    double qty = 0.0;
    for (int i = 0; i < pickedBinList.length; i++) {
      qty = qty + pickedBinList[i].quantity!;
    }
    return qty ?? 0.0;
  }

  String? error = "";
  String? exception = "";
  bool? isloadquantity = false;
  updatelocalbatchList(BuildContext context) async {
    isloadquantity = true;
    notifyListeners();
    if (selectedBin == null) return;

    final enteredQty = mycontroller[2].text.isEmpty
        ? 0.0
        : double.tryParse(mycontroller[2].text) ?? 0.0;

    if (enteredQty <= 0) return;

    if (pickedBinList.isEmpty) {
      if (enteredQty > pickupdetailslist[0].Total_Line_Order_Qty!) {
        final audio = AudioPlayer();
        await audio.stop();
        await audio.setAsset("Asset/Invalid_bin.mp3");
        audio.play();
        showdialogtoast(context, "Greater then Order Qty ..!!");
        mycontroller[2].clear();
        notifyListeners();
      } else if (enteredQty > selectedBinQty) {
        final audio = AudioPlayer();
        await audio.stop();
        await audio.setAsset("Asset/Invalid_bin.mp3");
        audio.play();
        showdialogtoast(context, "Greater then Bin Qty ..!!");
        mycontroller[2].clear();

        notifyListeners();
      } else {
        pickedBinList.add(
          GetbinCodeModel(
            binCode: selectedBin,
            quantity: enteredQty,
          ),
        );
        FocusScope.of(context).unfocus();
        mycontroller[2].clear();
        isloadquantity = false;
        notifyListeners();
      }
    } else {
      double qtyyy = 0.0;
      qtyyy = 0.0;
      for (int ij = 0; ij < pickedBinList.length; ij++) {
        qtyyy = qtyyy + pickedBinList[ij].quantity!;
        notifyListeners();
      }
      if ((qtyyy + enteredQty) > pickupdetailslist[0].Total_Line_Order_Qty!) {
        final audio = AudioPlayer();
        await audio.stop();
        await audio.setAsset("Asset/Invalid_bin.mp3");
        audio.play();
        showdialogtoast(context, "Greater then Order Qty ..!!");
        mycontroller[2].clear();
        notifyListeners();
      } else {
        int? ind;
        ind = null;
        bool isalreadyexist = false;
        isalreadyexist = false;
        notifyListeners();
        for (int i = 0; i < pickedBinList.length; i++) {
          if (pickedBinList[i].binCode == selectedBin) {
            isalreadyexist = true;
            ind = i;
            notifyListeners();
            break;
          }
        }
        if (isalreadyexist == true && ind != null) {
          if ((pickedBinList[ind].quantity! + enteredQty) > selectedBinQty) {
            final audio = AudioPlayer();
            await audio.stop();
            await audio.setAsset("Asset/Invalid_bin.mp3");
            audio.play();
            showdialogtoast(context, "Greater then Bin Qty ..!!");
            mycontroller[2].clear();
            FocusScope.of(context).unfocus();
            notifyListeners();
          } else {
            pickedBinList[ind].quantity =
                pickedBinList[ind].quantity! + enteredQty;
            mycontroller[2].clear();
            FocusScope.of(context).unfocus();
            notifyListeners();
          }
        } else {
          if (enteredQty > selectedBinQty) {
            final audio = AudioPlayer();
            await audio.stop();
            await audio.setAsset("Asset/Invalid_bin.mp3");
            audio.play();
            showdialogtoast(context, "Greater then Bin Qty ..!!");
            mycontroller[2].clear();
            FocusScope.of(context).unfocus();
            notifyListeners();
          } else {
            pickedBinList.add(
              GetbinCodeModel(
                binCode: selectedBin,
                quantity: enteredQty,
              ),
            );
            FocusScope.of(context).unfocus();
            mycontroller[2].clear();
            notifyListeners();
          }
        }
      }
    }
    isloadquantity = false;
    notifyListeners();
  }

  void updateBin(BuildContext context) {
    if (selectedBin == null) return;

    final enteredQty = mycontroller[2].text.isEmpty
        ? 0.0
        : double.tryParse(mycontroller[2].text) ?? 0.0;

    if (enteredQty <= 0) return;

    // ❌ Order qty validation
    if (enteredQty > pickupdetailslist[0].Total_Line_Order_Qty!) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text(
            "Qty should not exceed Order Qty (${pickupdetailslist[0].Total_Line_Order_Qty})",
          ),
        ),
      );
      return;
    }

    final index = pickedBinList.indexWhere((e) => e.binCode == selectedBin);

    final existingQty =
        index != -1 ? pickedBinList[index].quantity ?? 0.0 : 0.0;

    final newTotalQty = existingQty + enteredQty;

    // ❌ Bin stock validation
    if (newTotalQty > selectedBinQty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text(
            "Total Qty for this bin cannot exceed In-Stock ($selectedBinQty)",
          ),
        ),
      );
      return;
    }

    if (index != -1) {
      // ✅ UPDATE EXISTING BIN (NO DUPLICATE)
      pickedBinList[index].quantity = newTotalQty;
    } else {
      // ✅ ADD NEW BIN
      pickedBinList.add(
        GetbinCodeModel(
          binCode: selectedBin,
          quantity: enteredQty,
        ),
      );
    }

    // mycontroller[2].clear();
    notifyListeners();
  }

  void removePickedBin(int index) {
    pickedBinList.removeAt(index);
    notifyListeners();
  }

  double selectedBinQty = 0.0;
// double get selectedBinQty {
//   if (selectedBin == null) return 0.0;

//   final bin = apiBinStockList.firstWhere(
//     (e) => e.binCode == selectedBin,
//     orElse: () => GetbinCodeModel(quantity: 0.0),
//   );

//   return bin.quantity ?? 0.0;
// }

  checkselectedBin(String valuesss) {
    selectedBinQty = 0.0;
    notifyListeners();

    bool isload = false;
    isload = false;
    notifyListeners();
    int? index11;
    index11 = null;
    notifyListeners();
    for (int i = 0; i < binList.length; i++) {
      if (binList[i].binCode == valuesss) {
        index11 = i;
        notifyListeners();
        break;
      }
    }
    if (index11 != null) {
      selectedBin = binList[index11].binCode;
      selectedBinQty = selectedBinQty + binList[index11].binQty!;

      notifyListeners();
    }
  }

  fetchbin(BuildContext context) async {
    // binCodeList.clear();
    isloadquantity = false;
    notifyListeners();
    binList.clear();
    selectedBinQty = 0.0;
    apiBinStockList.clear();
    mycontroller[2].clear();
    binList.clear();
    notifyListeners();
    final value = await Getbinapi.getdata(mycontroller[1].text.toString(),
        pickupdetailslist[0].ItemCode.toString());

    if (value.stsCode! >= 200 && value.stsCode! <= 210) {
      if (value.data != null && value.data!.isNotEmpty) {
        binList = value.data ?? [];

        // ✅ Extract binCode safely
        // binCodeList = binList
        //     .where((e) => e.binCode != null && e.binCode!.isNotEmpty)
        //     .map((e) => e.binCode!)
        //     .toSet() // optional: removes duplicates
        //     .toList();

//        apiBinStockList = binList.map((e) {
//   return GetbinCodeModel(
//     binCode: e.binCode,
//     SerialBatchCode: e.serialBatchCode,
//     quantity: e.binQty ?? 0.0, // API stock
//   );
// }).toList();
        final audio = AudioPlayer();
        await audio.stop();
        await audio.setAsset("Asset/Invalid_bin.mp3");
        audio.play();
        mycontroller[1].text = SerialscannedCode!;
        //  disableKeyBoard(context);
        focus1.unfocus();
        notifyListeners();
        error = "";
        exception = "";
        notifyListeners();
      } else if (value.data == null || value.data!.isEmpty) {
        exception = "";
        error = value.respDesc;
        final audio = AudioPlayer();
        await audio.stop();
        await audio.setAsset("Asset/Invalid_bin.mp3");
        audio.play();
        showdialogtoast(context, "No data ..!!");
        mycontroller[1].clear();
        notifyListeners();
      }
    } else if (value.stsCode! >= 400 && value.stsCode! <= 410) {
      exception = "";
      error = value.respDesc;
      final audio = AudioPlayer();
      await audio.stop();
      await audio.setAsset("Asset/Invalid_bin.mp3");
      audio.play();
      showdialogtoast(context, "${value.respDesc}");
      mycontroller[1].clear();
      notifyListeners();
      notifyListeners();
    } else {
      error = "";
      final audio = AudioPlayer();
      await audio.stop();
      await audio.setAsset("Asset/Invalid_bin.mp3");
      audio.play();
      showdialogtoast(context, "${value.exception}");
      mycontroller[1].clear();
      notifyListeners();
      exception = value.exception.toString();
      notifyListeners();
    }
  }
  francisesecondpageclicked(LineDetails  filterlinesList)async{
    pickupdetailslist.clear();
    pickupdetailslist.add(
    PickupDetailList(
      ManageBy:filterlinesList. ManageBy, 
      Allocated_TimeStamp: filterlinesList.Allocated_TimeStamp, 
      BinCode:filterlinesList. BinCode, 
      Brand: filterlinesList.Brand, 
      Category:filterlinesList. Category, 
      CustomerCode:filterlinesList. CustomerCode, 
      CustomerMobile:filterlinesList. CustomerMobile, 
      CustomerName: filterlinesList.CustomerName, 
      Del_Address1: filterlinesList.Del_Address1, 
      Del_Address2: filterlinesList.Del_Address2, 
      Del_Address3: filterlinesList.Del_Address3, 
      Del_Area:filterlinesList. Del_Area, 
      Del_City:filterlinesList. Del_City, 
      Del_Country: filterlinesList.Del_Country, 
      Del_District:filterlinesList. Del_District, 
      Del_State: filterlinesList.Del_State, 
      DeliveryDate: filterlinesList.DeliveryDate, 
      DeliveryDueDate:filterlinesList. DeliveryDueDate, 
      DeliveryNo: filterlinesList.DeliveryNo, 
      DeliveryReturnReason: filterlinesList.DeliveryReturnReason, 
      DeliveryReturnedDateTime:filterlinesList. DeliveryReturnedDateTime, 
      DeliveryURL1:filterlinesList. DeliveryURL1, 
      Delivery_Pic1:filterlinesList. Delivery_Pic1, 
      Delivery_To: filterlinesList.DeliveryTo, 
      DispatchNo: filterlinesList.DispatchNo, 
      DispatchedDateTime: filterlinesList.DispatchedDateTime, 
      DocDate:filterlinesList. DocDate, 
      DocEntry:filterlinesList. DocEntry, 
      DocNumber:filterlinesList. DocNumber, 
      DriverName:filterlinesList. DriverName, 
      InvoiceDate: filterlinesList.InvoiceDate, 
      InvoiceNo:filterlinesList. InvoiceNo, 
      InvoiceTotal: filterlinesList.InvoiceTotal, 
      InvoiceURL1: filterlinesList.InvoiceURL1, 
      IsAllocated: filterlinesList.IsAllocated, 
      IsDeliveryReturned: filterlinesList.IsDeliveryReturned, 
      IsPickSlipGenerated:filterlinesList. IsPickSlipGenerated, 
      IsReserved: filterlinesList.IsReserved, 
      ItemCode:filterlinesList. ItemCode, 
      ItemName: filterlinesList.ItemName, 
      OrderNum: filterlinesList.OrderNum, 
      OrderStatus: filterlinesList.OrderStatus, 
      Pref_BatchSerial:filterlinesList. Pref_BatchSerial, 
      QRCode: filterlinesList.QRCode, 
      SerialBatch:filterlinesList. SerialBatch, 
      StoreCode: filterlinesList.StoreCode, 
      SubCategory:filterlinesList. SubCategory, 
      Total_Line_Order_Qty:filterlinesList. Total_Line_Order_Qty, 
      VehicleNo: filterlinesList.VehicleNo, 
      WhsCode: filterlinesList.WhsCode, 
      isDelivered:filterlinesList. isDelivered, 
      isDispatched:filterlinesList. isDispatched, 
      isInvoiced:filterlinesList. isInvoiced
      )  
    );
          
            final audio = AudioPlayer();
            
            audio.play();
            francisgo=true;
            mycontroller[1].clear();
            Get.toNamed(ConstantRoutes.detailspickup);

            mycontroller[0].clear(); 
  }

  callapiscan(BuildContext context) async {
    multiqrenabled = false;
    secondload = false;
    secondrespose = '';
    pickupdetailslist.clear();
    multiqrlist.clear();
    mycontroller[1].clear();
    SerialscannedCode = '';
    finalloading = false;
    loading = true;
    // binCodeList.clear();
    binList.clear();
    pickedBinList.clear();
    // apiBinStockList.clear();
    notifyListeners();

    if (scannedCode!.toLowerCase().contains("lqr")) {
      FocusScope.of(context).unfocus();
      await GetMultiQRApi.getdata(scannedCode).then((value) async {
        if (value.stcode! >= 200 && value.stcode! <= 210) {
          if (value.pickupheaderheader!.itemlist != null &&
              value.pickupheaderheader!.itemlist!.isNotEmpty) {
            multiqrlist = value.pickupheaderheader!.itemlist!;
            disableKeyBoard(context);

            final audio = AudioPlayer();
            await audio.stop();
            await audio.setAsset("Asset/next_click.mp3");
            audio.play();
            // FocusScope.of(context).unfocus();

// disableKeyBoard(context);
            Get.toNamed(ConstantRoutes.mulitiqrpage);

            // mycontroller[0].clear();
            loading = false;
            notifyListeners();
            log("pendinglist::" + pickupdetailslist.length.toString());
            notifyListeners();
          } else if (value.pickupheaderheader!.itemlist == null ||
              value.pickupheaderheader!.itemlist!.isEmpty) {
            loading = false;
            final audio = AudioPlayer();
            await audio.stop();
            await audio.setAsset("Asset/Invalid_bin.mp3");
            audio.play();
            showdialogtoast(context, "${value.message!}..!!No data Found..!!");
            mycontroller[0].clear();
            notifyListeners();
          }
        } else if (value.stcode! >= 400 && value.stcode! <= 410) {
          loading = false;
          showdialogtoast(
              context, "${value.message!}..!!${value.exception!}..!!");
          mycontroller[0].clear();
          notifyListeners();
        } else {
          if (value.exception!.contains("Network is unreachable")) {
            loading = false;
            showdialogtoast(context,
                "${value.message!}..!!Network Issue..\nTry again Later..!!");

            notifyListeners();
          } else {
            loading = false;
            showdialogtoast(
                context, "${value.message!}..!!${value.exception!}..!!");
            notifyListeners();
          }
        }
      });
    } else {
      await GetPickupApi.getdata(mycontroller[0].text).then((value) async {
        if (value.stcode! >= 200 && value.stcode! <= 210) {
          if (value.pickupheaderheader!.itemlist != null &&
              value.pickupheaderheader!.itemlist!.isNotEmpty) {
            pickupdetailslist = value.pickupheaderheader!.itemlist!;
            disableKeyBoard(context);
            final audio = AudioPlayer();
            await audio.stop();
            await audio.setAsset("Asset/next_click.mp3");
            audio.play();
            FocusScope.of(context).unfocus();
            Get.toNamed(ConstantRoutes.detailspickup);

            mycontroller[0].clear();

            loading = false;
            notifyListeners();
            log("pendinglist::" + pickupdetailslist.length.toString());
            notifyListeners();
          } else if (value.pickupheaderheader!.itemlist == null ||
              value.pickupheaderheader!.itemlist!.isEmpty) {
            loading = false;
            final audio = AudioPlayer();
            await audio.stop();
            await audio.setAsset("Asset/Invalid_bin.mp3");
            audio.play();
            showdialogtoast(context, "${value.message!}..!!No data Found..!!");
            mycontroller[0].clear();
            notifyListeners();
          }
        } else if (value.stcode! >= 400 && value.stcode! <= 410) {
          loading = false;
          showdialogtoast(
              context, "${value.message!}..!!${value.exception!}..!!");
          mycontroller[0].clear();
          notifyListeners();
        } else {
          if (value.exception!.contains("Network is unreachable")) {
            loading = false;
            showdialogtoast(context,
                "${value.message!}..!!Network Issue..\nTry again Later..!!");

            notifyListeners();
          } else {
            loading = false;
            showdialogtoast(
                context, "${value.message!}..!!${value.exception!}..!!");
            notifyListeners();
          }
        }
      });
    }
  }

  showdialogsave(
      BuildContext context, String? image, String title, String body) {
    showDialog(
        context: context,
        builder: (_) {
          final theme = Theme.of(context);
          return StatefulBuilder(builder: (context, setst) {
            return AlertDialog(
              contentPadding: EdgeInsets.all(0),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
              content: Container(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      height: Screens.padingHeight(context) * 0.13,
                      width: Screens.width(context),
                      decoration: BoxDecoration(
                          // color:Colors.green,
                          borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(8),
                              topRight: Radius.circular(8))),
                      child: Center(
                        child: Container(
                          child: Image.asset(
                            "$image", //Asset/check.png
                            height: Screens.padingHeight(context) * 0.1,
                            width: Screens.width(context) * 0.2,
                          ),
                        ),
                      ),
                    ),
                    Container(
                      // height: Screens.padingHeight(context)*0.2,
                      padding: EdgeInsets.symmetric(
                          horizontal: Screens.width(context) * 0.01,
                          vertical: Screens.padingHeight(context) * 0.005),
                      child: Column(
                        children: [
                          Container(
                            child: Text(
                              "$title",
                              textAlign: TextAlign.center,
                              style: theme.textTheme.bodyMedium!.copyWith(
                                  fontWeight: FontWeight.w500, fontSize: 18),
                            ),
                          ),
                          SizedBox(
                            height: Screens.padingHeight(context) * 0.01,
                          ),
                          Container(
                            child: Text(
                              "$body",
                              textAlign: TextAlign.center,
                              style: theme.textTheme.bodyMedium!
                                  .copyWith(fontWeight: FontWeight.normal),
                            ),
                          ),
                          SizedBox(
                            height: Screens.padingHeight(context) * 0.01,
                          ),
                          ElevatedButton(
                              onPressed: () {
                                setst(() {
                                  if (title.contains("Success")) {
    
                                    if(francisgo==true){
                                        Get.offAllNamed(
                                          ConstantRoutes.francisefirstpage);
                                    }
                                  else  if (multiqrenabled == true) {
                                      Get.offAllNamed(
                                          ConstantRoutes.mulitiqrpage);
                                    } else {
                                      Get.offAllNamed(ConstantRoutes.dashboard);
                                    }
                                  } else {
                                    
                                    Navigator.pop(context);
                                  }
                                });
                              },
                              child: Text("ok"))
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          });
        });
  }

  showdialogtoast(BuildContext context, String? message) {
    showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) {
          final theme = Theme.of(context);
          return StatefulBuilder(builder: (context, setst) {
            return WillPopScope(
              onWillPop: () async => false,
              child: AlertDialog(
                contentPadding: EdgeInsets.all(0),
                content: Container(
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(5),
                    topRight: Radius.circular(5),
                  )),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                            color: theme.primaryColor,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(5),
                              topRight: Radius.circular(5),
                            )),
                        width: Screens.width(context),
                        height: Screens.padingHeight(context) * 0.05,
                        alignment: Alignment.center,
                        child: Text(
                          "Alert",
                          style: theme.textTheme.bodyMedium!
                              .copyWith(color: Colors.white),
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.all(8),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                                child: Text(
                              "$message",
                              textAlign: TextAlign.center,
                            )),
                            SizedBox(
                              height: Screens.padingHeight(context) * 0.01,
                            ),

                            ElevatedButton(
                                onPressed: () {
                                  setst(() {
                                    Navigator.pop(context);
                                  });
                                },
                                child: Text("ok"))
                            //   ],
                            // )
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          });
        });
  }

  FocusNode focus1 = FocusNode();
  disableKeyBoard(BuildContext context) {
    FocusScopeNode focus = FocusScope.of(context);
    if (!focus.hasPrimaryFocus) {
      focus.unfocus();
    }
  }

  List<PostBatchModel> batchList = [];
  postbtchfinalApi(
    BuildContext context,
    String qrCode,
  ) async {
    batchList.clear();
    finalloading = true;
    notifyListeners();
    String? deviceID = await HelperFunctions.getDeviceIDSharedPreference();
    log("deviceID:::" + deviceID.toString());
    if (deviceID == null) {
      deviceID = await Config.getdeviceId();
      print("deviceID" + deviceID.toString());
      await HelperFunctions.saveDeviceIDSharedPreference(deviceID!);
      notifyListeners();
    }
    for (int i = 0; i < pickedBinList.length; i++) {
      batchList.add(PostBatchModel(
          binCode: pickedBinList[i].binCode,
          qrCode: qrCode,
          serialBatch: mycontroller[1].text.isEmpty
              ? ""
              : mycontroller[1].text.toString(),
          serialBatchQty: pickedBinList[i].quantity ?? 0.0,
          whsCode: ConstantValues.Whsecode));
    }
    await Postbatchapi.getData(batchList, deviceID).then((value) {
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        finalloading = false;
        notifyListeners();
        showdialogsave(
            context, "Asset/check.png", "Success", value.exception.toString());
        selectedBin = null;
        mycontroller[2].clear();
        notifyListeners();
      } else if (value.stcode! >= 400 && value.stcode! <= 410) {
        finalloading = false;
        notifyListeners();
        showdialogsave(context, "Asset/cancel.png", "Failed",
            "${value.message} ${value.exception.toString()}");
        selectedBin = null;
        mycontroller[2].clear();
        notifyListeners();
      } else {
        finalloading = false;
        selectedBin = null;
        mycontroller[2].clear();
        notifyListeners();
        showdialogsave(context, "Asset/cancel.png", "Failed",
            "Network Issue..Try again Later..!!");
      }
    });
  }

  Postfinalapi(String? qrcode, BuildContext context) async {
    focus1.unfocus();
    disableKeyBoard(context);
    finalloading = true;
    notifyListeners();
    String? deviceID = await HelperFunctions.getDeviceIDSharedPreference();
    log("deviceID:::" + deviceID.toString());
    if (deviceID == null) {
      deviceID = await Config.getdeviceId();
      print("deviceID" + deviceID.toString());
      await HelperFunctions.saveDeviceIDSharedPreference(deviceID!);
      notifyListeners();
    }
    await postpickupApi
        .getData(
            ConstantValues.Whsecode, qrcode!, mycontroller[1].text, deviceID)
        .then((value) async {
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        finalloading = false;
        notifyListeners();
        final audio = AudioPlayer();

        await audio.setAsset("Asset/next_click.mp3");
        audio.play();

        showdialogsave(
            context, "Asset/check.png", "Success", value.exception.toString());

        notifyListeners();
      } else if (value.stcode! >= 400 && value.stcode! <= 410) {
        finalloading = false;
        notifyListeners();
        final audio = AudioPlayer();
        await audio.setAsset("Asset/Invalid_bin.mp3");
        audio.play();
        disableKeyBoard(context);
        showdialogsave(context, "Asset/cancel.png", "Failed",
            "${value.message} ${value.exception.toString()}");
        notifyListeners();
      } else {
        if (value.exception!.contains("Network is unreachable")) {
          finalloading = false;
          final audio = AudioPlayer();
          await audio.stop();
          await audio.setAsset("Asset/Invalid_bin.mp3");
          audio.play();
          disableKeyBoard(context);
          showdialogsave(context, "Asset/cancel.png", "Failed",
              "Network Issue..Try again Later..!!");

          notifyListeners();
        } else {
          finalloading = false;
          final audio = AudioPlayer();
          await audio.stop();
          await audio.setAsset("Asset/Invalid_bin.mp3");
          audio.play();
          disableKeyBoard(context);
          showdialogsave(context, "Asset/cancel.png", "Failed",
              "${value.stcode} ${value.exception}..!!");

          notifyListeners();
        }
      }
    });
  }

  clearalldata() {
    francisgo=false;
    mycontroller[41].clear();
    francisesecondloading = false;
    franciseexception = '';
    franciseloading = false;
    isloadquantity = false;
    notifyListeners();
    selectedBinQty = 0.0;
    multiqrenabled = false;
    secondload = false;
    secondrespose = '';
    multiqrlist.clear();
    lottie = '';
    finalloading = false;
    loading = false;
    scannedCode = '';

    mycontroller[0].clear();
    mycontroller[1].clear();
    mycontroller[2].clear();
    SerialscannedCode = '';
    // binCodeList.clear();
    binList.clear();
    pickedBinList.clear();
    // apiBinStockList.clear();
    pickupdetailslist.clear();
    notifyListeners();
  }
}

class dummydata {
  int? AutoID;
  String? orderqrid;
  String? shortqrid;
  String? brand;
  String? segment;
  String? itemcode;
  String? itemname;
  String? serialnumber1;
  String? serialnumber2;
  String? bin;
  dummydata(
      {required this.AutoID,
      required this.bin,
      required this.brand,
      required this.itemcode,
      required this.itemname,
      required this.orderqrid,
      required this.segment,
      required this.serialnumber1,
      required this.serialnumber2,
      required this.shortqrid});
}

class GetbinCodeModel {
  String? binCode;
  double? quantity;
  String? SerialBatchCode;

  GetbinCodeModel({this.binCode, this.quantity, this.SerialBatchCode});
}
