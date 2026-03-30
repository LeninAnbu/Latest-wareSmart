import 'dart:developer';

import 'package:WareSmart/DBModel/DespatchDBModel.dart';
import 'package:WareSmart/DBhelper/DBhelper.dart';
import 'package:WareSmart/DBhelper/DBoperation.dart';
import 'package:WareSmart/Model/DespatchModel/DespatchgetJcoModel.dart';
import 'package:WareSmart/Model/DespatchModel/GetDesptachJcoScandetModel.dart';
import 'package:WareSmart/Model/DespatchModel/postreqModel.dart';
import 'package:WareSmart/Services/DesptachApi/GetDespatchJcoScandetApi.dart';
import 'package:WareSmart/Services/DesptachApi/GetDesptchJCoApi.dart';
import 'package:WareSmart/Services/DesptachApi/PostsaveApi.dart';
import 'package:WareSmart/constant/Screen.dart';
import 'package:WareSmart/constant/config.dart';
import 'package:WareSmart/constant/constantRoutes.dart';
import 'package:WareSmart/constant/constantvalues.dart';
import 'package:WareSmart/pages/Despatch/DespatchJcoscanPage.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:just_audio/just_audio.dart';
import 'package:sqflite/sqflite.dart';

class Newdespatchcontrollerjco extends ChangeNotifier {
  
  List<postdesptachreq> postreqmodel = [];
  List<Desplines> finaldesplines = [];
  bool finalloading = false;
  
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
                                    Get.offAllNamed(ConstantRoutes.dashboard);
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
  validatefinal(BuildContext context) async {
     finalloading = true;
      notifyListeners();
    // if (formkey[0].currentState!.validate()) {
      finaldesplines.clear();
      postreqmodel.clear();
      for(int i=0;i<seconddespatchJcoScanModelList.length;i++){
         List<Desplines>? desplines = [];
      // desplines.add(Desplines(
      //   qrcode: DesQRlist[i].QRCode)
      //   );
 finaldesplines.add(Desplines(
        qrcode: seconddespatchJcoScanModelList[i].QRCode)
        );
 log("finaldesplines::"+finaldesplines.length.toString());
      }
      postreqmodel.add(postdesptachreq(
          desplines: finaldesplines,
          docdate: Config.currentDate(),
          drivercontact: seconddespatchJcoScanModelList[0].DriverContactNo,
          drivername: seconddespatchJcoScanModelList[0].DriverName,
          routecode: null,
          vehno: seconddespatchJcoScanModelList[0].VehicleNo,
          whscode: ConstantValues.Whsecode));
      // List<Desplines>? desplines = [];
      // desplines.add(Desplines(qrcode: mycontroller[5].text));
     
      await postDesSaveApi.getData(postreqmodel).then((value) async {
        if (value.stcode! >= 200 && value.stcode! <= 210) {
            final Database db = (await DBhelper.getinstance())!;
    await DBoperation.Despatchdelteserial(seconddespatchJcoModelList!.TripNumber!,db );
          finalloading = false;
          notifyListeners();
          final audio = AudioPlayer();

          await audio.setAsset("Asset/next_click.mp3");
          audio.play();


          showdialogsave(context, "Asset/check.png", "Success",
              value.exception.toString());

          notifyListeners();
        } else if (value.stcode! >= 400 && value.stcode! <= 410) {
          finalloading = false;
          notifyListeners();
          final audio = AudioPlayer();
          await audio.setAsset("Asset/Invalid_bin.mp3");
          audio.play();
          // disableKeyBoard(context);
          showdialogsave(context, "Asset/cancel.png", "Failed",
              "${value.message}..${value.exception.toString()}");
          notifyListeners();
        } else {
          if (value.exception!.contains("Network is unreachable")) {
            finalloading = false;
            final audio = AudioPlayer();
            await audio.stop();
            await audio.setAsset("Asset/Invalid_bin.mp3");
            audio.play();
            //  disableKeyBoard(context);
            showdialogsave(context, "Asset/cancel.png", "Failed",
                "Network Issue..Try again Later..!!");

            notifyListeners();
          } else {
            finalloading = false;
            final audio = AudioPlayer();
            await audio.stop();
            await audio.setAsset("Asset/Invalid_bin.mp3");
            audio.play();
            // disableKeyBoard(context);
            showdialogsave(context, "Asset/cancel.png", "Failed",
                "${value.stcode}..${value.exception}..!!");

            notifyListeners();
          }
        }
      });
    // }
  }
  checkfinal(){
    bool isfinalcheck =false;
    int value=checkcount();
    if(value ==seconddespatchJcoScanModelList.length ){
      isfinalcheck=true;
    }
return isfinalcheck;
  }
  checkcount() {
    int ind = 0;
    ind = 0;
    for (int i = 0; i < seconddespatchJcoScanModelList.length; i++) {
      if (seconddespatchJcoScanModelList[i].isdone == true) {
        ind = ind + 1;
      }
      // notifyListeners();
    }
    return ind;
  }

  deleteparticular(DespatchJcoScanModelList seconddespatchJcoScanMode) async {
    final Database db = (await DBhelper.getinstance())!;
    await DBoperation.Despatchdelteparticularserial(
        seconddespatchJcoScanMode.SerialNo.toString(),
        seconddespatchJcoScanMode.TripNumber!,
        seconddespatchJcoScanMode.QRCode.toString(),
        db);
    notifyListeners();
    final audio = AudioPlayer();
    await audio.stop();
    await audio.setAsset("Asset/scan_serial_correct.mp3");
    audio.play();
   secondpageinit();
    notifyListeners();
  }

  DespatchJcoModelList? seconddespatchJcoModelList;
  String putawayserialscan = '';
  bool iscamera = false;
  FocusNode focus1 = FocusNode();
  List<GlobalKey<FormState>> formkey =
      new List.generate(6, (i) => new GlobalKey<FormState>());
  List<TextEditingController> mycontroller =
      List.generate(50, (i) => TextEditingController());
  secondpageinit() {
    clearsecondpage();
    secondpageapicall();
  }

  bool? secondisloading = false;
  String? secondexception = '';
  String secondlottie = '';
  clearsecondpage() {
    finalloading=false;
    DBList.clear();
    mycontroller[0].clear();
    putawayserialscan = '';
    secondisloading = false;
    secondexception = '';
    secondlottie = '';
    AlldespatchJcoScanModelList.clear();
    notifyListeners();
  }

  int? indexscanning;
  bool itemAlreadyscanned = false;
  scanneddataget(BuildContext context) async {
    final Database db = (await DBhelper.getinstance())!;
    itemAlreadyscanned = false;
    indexscanning = null;
    notifyListeners();

    for (int i = 0; i < seconddespatchJcoScanModelList.length; i++) {
      if ((seconddespatchJcoScanModelList[i].SerialNo == putawayserialscan) ||
          (seconddespatchJcoScanModelList[i].QRCode == putawayserialscan)) {
        itemAlreadyscanned = true;
        indexscanning = i;
        notifyListeners();
        break;
      }
    }
    if (itemAlreadyscanned == true) {
      await DBoperation.DespatchdbExists(
              seconddespatchJcoScanModelList[indexscanning!].TripNumber!,
              seconddespatchJcoScanModelList[indexscanning!]
                  .SerialNo
                  .toString(),
              seconddespatchJcoScanModelList[indexscanning!].QRCode.toString(),
              db)
          .then((value) {
        if (value != null) {
          showdialogserial(context, db);
        } else {
          addselectedlist(
              seconddespatchJcoScanModelList[indexscanning!], context);
          notifyListeners();
        }
      });
    } else {
      showtoastforscanning("No Data in this Trip Number..!!");
      mycontroller[0].clear();
      notifyListeners();
    }
  }

  addselectedlist(
      DespatchJcoScanModelList filterputawaylist, BuildContext context) async {
    final Database db = (await DBhelper.getinstance())!;
    var values = Despatchdbmodel(
        DocEntry: seconddespatchJcoModelList!.DocEntry!,
        DriverContactNo: filterputawaylist.DriverContactNo,
        DriverName: filterputawaylist.DriverName,
        TripDate: filterputawaylist.TripDate,
        VehicleNo: filterputawaylist.VehicleNo,
        itemCode: filterputawaylist.ItemCode,
        itemDescription: filterputawaylist.ItemDescription,
        qRCode: filterputawaylist.QRCode,
        serialNo: filterputawaylist.SerialNo,
        tripNumber: filterputawaylist.TripNumber);

    await DBoperation.Despatchinsert(values, db).then((value) async {
      final audio = AudioPlayer();
      await audio.stop();

      await audio.setAsset("Asset/scan_serial_correct.mp3");
      audio.play();
    secondpageinit();
      notifyListeners();
    });
  }

  showdialogserial(BuildContext context, Database db) async {
    notifyListeners();
    final audio = AudioPlayer();
    await audio.stop();

    await audio.setAsset("Asset/scan_serial_wrong.mp3");
    audio.play();
    showDialog(
        context: context,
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
                              "Serial/Qrcode Already Scanned..",
                              //Bin has been allocated for this serial number..do you wish to reallocate the bin??
                              textAlign: TextAlign.center,
                            )),
                            SizedBox(
                              height: Screens.padingHeight(context) * 0.02,
                            ),
                            Center(
                              child: ElevatedButton(
                                  onPressed: () {
                                    setst(() {
                                      // clearselectedlist();
                                      // resetfirst();
                                      // notifyListeners();
                                      Navigator.pop(context);
                                    });
                                  },
                                  child: Text("ok")),
                            ),
                            // Row(
                            //   mainAxisAlignment: MainAxisAlignment.center,
                            //   children: [
                            //     ElevatedButton(
                            //         onPressed: () {
                            //           setst(() {
                            //             DBoperation.putawaydelete(
                            //                     filterputawaylist[
                            //                             indexscanning!]
                            //                         .DocNum!,
                            //                     filterputawaylist[
                            //                             indexscanning!]
                            //                         .SerialBatchCode!,
                            //                         filterputawaylist[
                            //                             indexscanning!]
                            //                         .SerialBatchQty!.toInt(),
                            //                     db)
                            //                 .then((val)async {
                            //                 await DBoperation.  updateBatchexist(filterputawaylist[
                            //                             indexscanning!]
                            //                         .ID!,filterputawaylist[
                            //                             indexscanning!]
                            //                         .SerialBatchQty!.toInt(),filterputawaylist[
                            //                             indexscanning!]
                            //                         .SerialBatchCode!,'',db);
                            //               addselectedlist(filterputawaylist[
                            //                   indexscanning!]);
                            //             });

                            //             notifyListeners();
                            //             Navigator.pop(context);
                            //           });
                            //         },
                            //         child: Text("Yes")),
                            //     SizedBox(
                            //       width: Screens.width(context) * 0.02,
                            //     ),
                            //     ElevatedButton(
                            //         onPressed: () {
                            //           setst(() {
                            //             clearselectedlist();
                            //             resetfirst();
                            //             notifyListeners();
                            //             Navigator.pop(context);
                            //           });
                            //         },
                            //         child: Text("No"))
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

  void showtoastforscanning(String string) {
    Fluttertoast.showToast(
        msg: "$string",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 14.0);
  }

  List<Despatchdbmodel> DBList = [];
  checkdb2() async {
    DBList.clear();
    notifyListeners();
    final Database db = (await DBhelper.getinstance())!;
    DBList = await DBoperation.getAllDespatchTrip(
        seconddespatchJcoModelList!.TripNumber!, db);
    notifyListeners();
    if (DBList.isNotEmpty) {
      for (int i = 0; i < DBList.length; i++) {
        checkapi(DBList[i]);
      }
    }
    notifyListeners();
    secondisloading = false;
    secondexception = '';
    notifyListeners();
  }

  checkapi(Despatchdbmodel dbcall) {
    for (int i = 0; i < seconddespatchJcoScanModelList.length; i++) {
      if (seconddespatchJcoScanModelList[i].SerialNo == dbcall.serialNo &&
          seconddespatchJcoScanModelList[i].QRCode == dbcall.qRCode &&
          seconddespatchJcoScanModelList[i].ItemCode == dbcall.itemCode) {
        seconddespatchJcoScanModelList[i].isdone = true;
        notifyListeners();
      }
      notifyListeners();
    }
  }

  List<DespatchJcoScanModelList> AlldespatchJcoScanModelList = [];
  List<DespatchJcoScanModelList> seconddespatchJcoScanModelList = [];
  secondpageapicall() async {
    AlldespatchJcoScanModelList.clear();
    secondisloading = true;
    secondexception = '';
    secondlottie = '';
    seconddespatchJcoScanModelList.clear();
    notifyListeners();
    await GetdesptchjcoscandetApi.getdata(seconddespatchJcoModelList!.DocEntry!)
        .then((value) {
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        if (value.desjcoheader!.despatchJcoScanModelList != null &&
            value.desjcoheader!.despatchJcoScanModelList!.isNotEmpty) {
          secondisloading = false;
          secondexception = '';
          AlldespatchJcoScanModelList =
              value.desjcoheader!.despatchJcoScanModelList!;
          seconddespatchJcoScanModelList =
              value.desjcoheader!.despatchJcoScanModelList!;
          checkdb2();
          notifyListeners();
        } else if (value.desjcoheader!.despatchJcoScanModelList == null ||
            value.desjcoheader!.despatchJcoScanModelList!.isEmpty) {
          secondlottie = 'Asset/no-data.png';
          secondisloading = false;
          secondexception = "No data Found..!!";
          notifyListeners();
        }
      } else if (value.stcode! >= 400 && value.stcode! <= 410) {
        secondisloading = false;
        secondlottie = '';
        secondexception = "${value.stcode}..${value.exception}..!!";
        notifyListeners();
      } else {
        if (value.exception!.contains("Network is unreachable")) {
          secondlottie = 'Asset/network-signal.png';
          secondisloading = false;
          secondexception =
              "'${value.stcode!}..!!Network Issue..\nTry again Later..!!";
          notifyListeners();
        } else {
          secondlottie = 'Asset/warning.png';
          secondisloading = false;
          secondexception = "${value.stcode}..${value.exception}..!!";
          notifyListeners();
        }
      }
    });
  }

  init() {
    clearAll();
    callApi();
    notifyListeners();
  }

  clearAll() {
    isloading = false;
    exception = '';
    lottie = '';
    notifyListeners();
  }

  listonclicked(DespatchJcoModelList datalist) {
    seconddespatchJcoModelList = datalist;
    Get.toNamed(ConstantRoutes.newDespatchjcoscanpage);
    notifyListeners();
  }

  bool? isloading = false;
  String? exception = '';
  String lottie = '';
  List<DespatchJcoModelList> despatchJcoModelList = [];
  callApi() async {
    lottie = '';
    isloading = true;
    exception = '';
    notifyListeners();
    await GetdesptchjcoApi.getdata().then((value) {
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        if (value.desjcoheader!.despatchJcoModelList != null &&
            value.desjcoheader!.despatchJcoModelList!.isNotEmpty) {
          isloading = false;
          exception = '';
          despatchJcoModelList = value.desjcoheader!.despatchJcoModelList!;

          notifyListeners();
        } else if (value.desjcoheader!.despatchJcoModelList == null ||
            value.desjcoheader!.despatchJcoModelList!.isEmpty) {
          lottie = 'Asset/no-data.png';
          isloading = false;
          exception = "No data Found..!!";
          notifyListeners();
        }
      } else if (value.stcode! >= 400 && value.stcode! <= 410) {
        isloading = false;
        lottie = '';
        exception = "${value.stcode}..${value.exception}..!!";
        notifyListeners();
      } else {
        if (value.exception!.contains("Network is unreachable")) {
          lottie = 'Asset/network-signal.png';
          isloading = false;
          exception =
              "'${value.stcode!}..!!Network Issue..\nTry again Later..!!";
          notifyListeners();
        } else {
          lottie = 'Asset/warning.png';
          isloading = false;
          exception = "${value.stcode}..${value.exception}..!!";
          notifyListeners();
        }
      }
    });
  }
}
