import 'dart:developer';

import 'package:WareSmart/Model/VehicleInModel/GetVehicleDetModel.dart';
import 'package:WareSmart/Services/VehicleInApi/GetVehicleApi.dart';
import 'package:WareSmart/constant/Screen.dart';
import 'package:WareSmart/constant/config.dart';
import 'package:WareSmart/constant/constantRoutes.dart';
import 'package:WareSmart/controller/VehicleInRegController/NewVehicleInRegController.dart';
import 'package:WareSmart/pages/Vehicle-In-Register/NewVehicleInRegister.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:intl/intl.dart';

class Vehicleinregcontroller extends ChangeNotifier {
  mavevaluestoedit(int index){
    Newvehicleinregcontroller.iscomefrommain.clear();
    Newvehicleinregcontroller.editattachement.clear();
    notifyListeners();
    Newvehicleinregcontroller.iscomefrommain.add(VehicleInReg[index].Purpose.toString());
     Newvehicleinregcontroller.iscomefrommain.add(VehicleInReg[index].VehicleNo.toString());
     Newvehicleinregcontroller.iscomefrommain.add(VehicleInReg[index].Remarks.toString());
     Newvehicleinregcontroller.iscomefrommain.add(VehicleInReg[index].FromParty.toString());
     Newvehicleinregcontroller.iscomefrommain.add(VehicleInReg[index].DocRef.toString());
     Newvehicleinregcontroller.iscomefrommain.add(VehicleInReg[index].DriverName.toString());
     Newvehicleinregcontroller.iscomefrommain.add(VehicleInReg[index].DriverMobile.toString());
     Newvehicleinregcontroller.iscomefrommain.add(VehicleInReg[index].StartingKM.toString());
     Newvehicleinregcontroller.iscomefrommain.add(VehicleInReg[index].StartingKMUrl.toString());
     Newvehicleinregcontroller.iscomefrommain.add(VehicleInReg[index].VehicleImgUrl.toString());
      Newvehicleinregcontroller.iscomefrommain.add(VehicleInReg[index].DocEntry.toString());
     for(int i=0;i<VehicleInRegItems.length;i++){
if(VehicleInRegItems[i].Veh_RegEntry ==VehicleInReg[index].DocEntry.toString()){
  Newvehicleinregcontroller.editattachement.add(
    Editattachement(
      AttachUrl: VehicleInRegItems[i].AttachUrl, 
      Veh_RegEntry: VehicleInRegItems[i].Veh_RegEntry, 
      DocEntry: VehicleInRegItems[i].DocEntry
      )
  );
}
notifyListeners();
     }
     NewvehicleinregisterState.iscomefrommain=true;
     Get.toNamed(ConstantRoutes.newvehicleinregmain);
     notifyListeners();

  }
  String? ToapiNdatesend = '';
  String? ToapiNdate = '';
  String? TOerrorTime = '';
  String? apiNdatesend = '';
  String? apiNdate = '';
  String? errorTime = '';
  TogetDate(BuildContext context) async {
    errorTime = "";

    DateTime? pickedDate = await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime(2020),
        lastDate: DateTime(2100));
//  firstDate: DateTime.now().subtract(Duration(days: 1)),
//   lastDate: DateTime(2100),
    if (pickedDate != null) {
      //  var date = DateTime.parse(pickedDate);
      // print("data::" + pickedDate.toString());
      ToapiNdate = pickedDate.toString();
      ToapiNdatesend = DateFormat('yyyy-MM-dd').format(pickedDate);
      log("message::" + apiNdatesend.toString());
      var datetype = DateFormat('dd-MM-yyyy').format(pickedDate);
      mycontroller[2].text = datetype;
      notifyListeners();
    } else {
      // print("Date is not selected");
    }
    notifyListeners();
  }

  getDate(BuildContext context) async {
    errorTime = "";

    DateTime? pickedDate = await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime(2020),
        lastDate: DateTime(2100));
//  firstDate: DateTime.now().subtract(Duration(days: 1)),
//   lastDate: DateTime(2100),
    if (pickedDate != null) {
      //  var date = DateTime.parse(pickedDate);
      // print("data::" + pickedDate.toString());
      apiNdate = pickedDate.toString();
      apiNdatesend = DateFormat('yyyy-MM-dd').format(pickedDate);
      log("message::" + apiNdatesend.toString());
      var datetype = DateFormat('dd-MM-yyyy').format(pickedDate);
      mycontroller[1].text = datetype;
      ToapiNdatesend = '';
      mycontroller[2].text = '';
      ToapiNdate = '';
      notifyListeners();
    } else {
      // print("Date is not selected");
    }
    notifyListeners();
  }

  showbottomsheetnew(BuildContext context) async {
    ToapiNdatesend = '';
    ToapiNdate = '';
    TOerrorTime = '';
    apiNdatesend = '';
    apiNdate = '';
    errorTime = '';
    mycontroller[1].clear();
    mycontroller[2].clear();
    notifyListeners();
    showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.grey[100],
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        )),
        builder: (_) {
          final theme = Theme.of(context);
          return StatefulBuilder(builder: (conte, st) {
            return SafeArea(
              child: Padding(
                padding: MediaQuery.of(conte).viewInsets,
                child: SingleChildScrollView(
                    child: Container(
                  padding:
                      EdgeInsets.only(left: 10, right: 10, top: 10, bottom: 10),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                       SizedBox(
                        height: Screens.padingHeight(context) * 0.01,
                      ),
                      Container(
                        child: Text(
                          "From Date :",
                          style: theme.textTheme.bodyMedium!.copyWith(
                             fontSize: 15, fontWeight: FontWeight.w600,
                              color: theme.primaryColor)  ),
                      ),
                      SizedBox(
                        height: Screens.padingHeight(context) * 0.005,
                      ),
                      Container(
                        child: TextFormField(
                          controller: mycontroller[1],
                          readOnly: true,
                          style: theme.textTheme.bodyMedium
                              ?.copyWith(backgroundColor: Colors.white),
                          decoration: InputDecoration(
                            fillColor: Colors.white,
                            suffixIcon: IconButton(
                                padding: EdgeInsets.only(
                                    top: Screens.bodyheight(context) * 0.002),
                                onPressed: () {
                                  st(() {
                                    getDate(context);
                                  });
                                },
                                icon: Icon(
                                  Icons.date_range,
                                  color: theme.primaryColor,
                                )),
                            filled: true,
                            focusedErrorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5),
                              borderSide: BorderSide(color: Colors.red),
                            ),
                            errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5),
                              borderSide: BorderSide(color: Colors.red),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5),
                              borderSide: BorderSide(color: theme.primaryColor),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5),
                              borderSide: BorderSide(color: theme.primaryColor),
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 11,
                              horizontal: 10,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: Screens.padingHeight(context) * 0.01,
                      ),
                      Container(
                        child: Text(
                          "To Date :",
                          style: theme.textTheme.bodyMedium!.copyWith(
                              fontSize: 15, fontWeight: FontWeight.w600,
                              color: theme.primaryColor
                              ),
                        ),
                      ),
                      SizedBox(
                        height: Screens.padingHeight(context) * 0.005,
                      ),
                      Container(
                        child: TextFormField(
                          controller: mycontroller[2],
                          readOnly: true,
                          style: theme.textTheme.bodyMedium
                              ?.copyWith(backgroundColor: Colors.white),
                          decoration: InputDecoration(
                            fillColor: Colors.white,
                            suffixIcon: IconButton(
                                padding: EdgeInsets.only(
                                    top: Screens.bodyheight(context) * 0.002),
                                onPressed: () {
                                  st(() {
                                    TogetDate(context);
                                  });
                                },
                                icon: Icon(
                                  Icons.date_range,
                                  color: theme.primaryColor,
                                )),
                            filled: true,
                            focusedErrorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5),
                              borderSide: BorderSide(color: Colors.red),
                            ),
                            errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5),
                              borderSide: BorderSide(color: Colors.red),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5),
                              borderSide: BorderSide(color: theme.primaryColor),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5),
                              borderSide: BorderSide(color: theme.primaryColor),
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 11,
                              horizontal: 10,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: Screens.padingHeight(context) * 0.02,
                      ),
                      Container(
                        alignment: Alignment.center,
                        child: ElevatedButton(
                            onPressed: () {
                              st(() {
                                Navigator.pop(context);
                                clearAll();
                                getAllApi(apiNdatesend.toString(),
                                    ToapiNdatesend.toString());
                              });
                            },
                            child: Text("Search")),
                      ),
                    ],
                  ),
                )),
              ),
            );
          });
        });
  }

  String lottie = '';
  List<GlobalKey<FormState>> formkey =
      new List.generate(6, (i) => new GlobalKey<FormState>());
  List<TextEditingController> mycontroller =
      List.generate(50, (i) => TextEditingController());
  Config config = Config();
  init() {
    clearAll();
    getAllApi(
      Config.currentDateneww(),
      Config.currentDateneww(),
    );
    notifyListeners();
  }

  clearAll() {
    lottie = '';
    exception = '';
    VehicleInReg.clear();
    VehicleInRegItems.clear();
    isloading = false;
    notifyListeners();
  }

  String? exception = '';
  bool isloading = false;
  List<vehicleInRegister> VehicleInReg = [];
  List<vehicleInRegisterItems> VehicleInRegItems = [];
  getAllApi(String fromdata, String todate) async {
    exception = '';
    lottie = '';
    VehicleInReg.clear();
    VehicleInRegItems.clear();
    isloading = true;
    notifyListeners();
    await GetVehicleInApi.getdata(fromdata, todate).then((value) {
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        if (value.getInwByidheader!.VehicleInReg != null &&
            value.getInwByidheader!.VehicleInReg!.isNotEmpty) {
          VehicleInReg = value.getInwByidheader!.VehicleInReg!;
          VehicleInRegItems=value.getInwByidheader!.VehicleInRegItems!;
          exception = '';
          isloading = false;
          notifyListeners();
        } else if (value.getInwByidheader!.VehicleInReg == null ||
            value.getInwByidheader!.VehicleInReg!.isEmpty) {
          lottie = 'Asset/no-data.png';
          exception = 'No data Found..!!';
          isloading = false;
          notifyListeners();
        }
      } else if (value.stcode! >= 400 && value.stcode! <= 410) {
        lottie = 'Asset/warning.png';
        exception = '${value.exception}..!!';
        isloading = false;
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
          exception = '${value.exception}..!!';
          isloading = false;
          notifyListeners();
        }

        notifyListeners();
      }
    });
  }
}
