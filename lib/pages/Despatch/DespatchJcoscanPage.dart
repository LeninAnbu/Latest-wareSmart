import 'dart:developer';
import 'dart:io';

import 'package:WareSmart/Model/DespatchModel/DespatchgetJcoModel.dart';
import 'package:WareSmart/constant/Screen.dart';
import 'package:WareSmart/constant/constantRoutes.dart';
import 'package:WareSmart/constant/constantvalues.dart';
import 'package:WareSmart/constant/testStyle.dart';
import 'package:WareSmart/controller/DespatchController/NewDespatchControllerJco.dart';
import 'package:WareSmart/widgets/mobilescanner.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

class DespatchjcoScanPage extends StatefulWidget {
  const DespatchjcoScanPage({super.key});

  @override
  State<DespatchjcoScanPage> createState() => DespatchjcoScanPageState();
}

class DespatchjcoScanPageState extends State<DespatchjcoScanPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<Newdespatchcontrollerjco>().secondpageinit();
    });
  }

  DateTime? currentBackPressTime;
  Future<bool> onbackpress() {
    DateTime now = DateTime.now();

    if (currentBackPressTime == null ||
        now.difference(currentBackPressTime!) > Duration(seconds: 2)) {
      currentBackPressTime = now;
      print("object");
      Get.offAllNamed(ConstantRoutes.newDespatchjco);
      return Future.value(true);
    } else {
      return Future.value(true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return WillPopScope(
      onWillPop: onbackpress,
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
            title: Text("New Despatch"),
            centerTitle: true,
            automaticallyImplyLeading: false),
        body: SafeArea(
          child: GestureDetector(
            behavior: HitTestBehavior.translucent,
            onHorizontalDragUpdate: (details) {
              log("message");
              if (Platform.isIOS) {
                print(details.primaryDelta);
                if (details.primaryDelta! > 6) {
                  setState(() {
                    onbackpress();
                  });
                }
              }
            },
            child: Container(
              width: Screens.width(context),
              padding: EdgeInsets.only(
                  left: Screens.width(context) * 0.03,
                  right: Screens.width(context) * 0.03,
                  top: Screens.padingHeight(context) * 0.01),
              child: Column(
                children: [
                  context
                              .read<Newdespatchcontrollerjco>()
                              .seconddespatchJcoModelList ==
                          null
                      ? Container()
                      : Container(
                          child: Text(
                            "Doc Entry : ${context.read<Newdespatchcontrollerjco>().seconddespatchJcoModelList!.DocEntry}",
                            style: TextStyles.headline2(context),
                          ),
                        ),
                  context
                              .read<Newdespatchcontrollerjco>()
                              .seconddespatchJcoModelList ==
                          null
                      ? Container()
                      : Container(
                          child: Text(
                            "Trip Number : ${context.read<Newdespatchcontrollerjco>().seconddespatchJcoModelList!.TripNumber}",
                            style: TextStyles.headline2(context),
                          ),
                        ),
                  context
                              .read<Newdespatchcontrollerjco>()
                              .seconddespatchJcoModelList ==
                          null
                      ? Container()
                      : Container(
                          child: Text(
                            "Count : ${context.read<Newdespatchcontrollerjco>().checkcount()}/${context.read<Newdespatchcontrollerjco>().seconddespatchJcoScanModelList.length}",
                            style: TextStyles.headline2(context),
                          ),
                        ),
                        SizedBox(
                          height: Screens.padingHeight(context)*0.005,
                        ),
                  Container(
                    height: Screens.padingHeight(context) * 0.06,
                    decoration: BoxDecoration(
                        color: Colors.grey.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.black26)),
                    child: TextField(
                      readOnly: false,
                      cursorColor: theme.primaryColor,
                      controller:
                          context.read<Newdespatchcontrollerjco>().mycontroller[0],
                      autocorrect: false,
                      focusNode: context.read<Newdespatchcontrollerjco>().focus1,
                      onChanged: (v) {
                        setState(() {
                          // context
                          //     .read<Newdespatchcontrollerjco>()
                          //     .SearchFilterPending(v);
                        });
                      },
                      onEditingComplete: () {
                        setState(() {
                          if (context
                              .read<Newdespatchcontrollerjco>()
                              .mycontroller[0]
                              .text
                              .isNotEmpty) {
                            context
                                    .read<Newdespatchcontrollerjco>()
                                    .putawayserialscan =
                                context
                                    .read<Newdespatchcontrollerjco>()
                                    .mycontroller[0]
                                    .text;
                            context
                                .read<Newdespatchcontrollerjco>()
                                .scanneddataget(context);
                          } else {
                            // context.read<Newdespatchcontrollerjco>().resetfirst();
                          }
                        });
                      },
                      onTap: () {
                        setState(() {
                          context.read<Newdespatchcontrollerjco>().focus1.unfocus();
                        });
                      },
                      style: TextStyles.bodytext2(context),
                      decoration: InputDecoration(
                        // contentPadding:EdgeInsets.all(0),
                        hintText: 'Scan Barcode..',
          
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
          
                        suffixIcon: ConstantValues.scanneruser == true
                            ? Container(width: Screens.width(context) * 0.01)
                            : IconButton(
                                iconSize: Screens.padingHeight(context) * 0.03,
                                color: theme.primaryColor,
                                onPressed: context
                                            .watch<Newdespatchcontrollerjco>()
                                            .iscamera ==
                                        true
                                    ? () {}
                                    : () {
                                        setState(() {
                                          context
                                              .read<Newdespatchcontrollerjco>()
                                              .iscamera = true;
                                          QRscannerState.despatchserial = true;
                                        });
          
                                        Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    QRscanner())).then((value) {
                                          setState(() {
                                            context
                                                .read<Newdespatchcontrollerjco>()
                                                .iscamera = false;
                                          });
                                          if (context
                                                  .read<Newdespatchcontrollerjco>()
                                                  .putawayserialscan !=
                                              '') {
                                            context
                                                .read<Newdespatchcontrollerjco>()
                                                .scanneddataget(context);
                                          }
                                        });
                                      },
                                icon: Icon(
                                  Icons.qr_code_outlined,
                                )),
          
                        contentPadding: EdgeInsets.symmetric(
                          vertical: Screens.padingHeight(context) * 0.02,
                          horizontal: 5,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: Screens.padingHeight(context) * 0.01,
                  ),
                  Expanded(
                      child: context.watch<Newdespatchcontrollerjco>().secondisloading ==
                                  false &&
                              context
                                  .read<Newdespatchcontrollerjco>()
                                  .secondexception!
                                  .isEmpty &&
                              context
                                  .read<Newdespatchcontrollerjco>()
                                  .seconddespatchJcoScanModelList
                                  .isEmpty
                          ? Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    child: Image.asset('Asset/no-data.png',
                                        height: Screens.padingHeight(context) * 0.2,
                                        width: Screens.width(context) * 0.4),
                                  ),
                                  Text("No Data..!!"),
                                ],
                              ),
                            )
                          : context
                                          .watch<Newdespatchcontrollerjco>()
                                          .secondisloading ==
                                      true &&
                                  context
                                      .read<Newdespatchcontrollerjco>()
                                      .secondexception!
                                      .isEmpty &&
                                  context
                                      .read<Newdespatchcontrollerjco>()
                                      .seconddespatchJcoScanModelList
                                      .isEmpty
                              ? Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Center(
                                      child: SpinKitThreeBounce(
                                        size: Screens.width(context) * 0.1,
                                        color: theme.primaryColor,
                                      ),
                                    ),
                                  ],
                                )
                              : context
                                              .watch<Newdespatchcontrollerjco>()
                                              .secondisloading ==
                                          false &&
                                      context
                                          .read<Newdespatchcontrollerjco>()
                                          .secondexception!
                                          .isEmpty &&
                                      context
                                          .read<Newdespatchcontrollerjco>()
                                          .seconddespatchJcoScanModelList
                                          .isNotEmpty
                                  ? ListView.builder(
                                      itemCount: context
                                          .read<Newdespatchcontrollerjco>()
                                          .seconddespatchJcoScanModelList
                                          .length,
                                      itemBuilder: (context, index) {
                                        return Container(
                                          padding: EdgeInsets.symmetric(
                                              // horizontal: Screens.width(context) * 0.02,
                                              vertical:
                                                  Screens.padingHeight(context) *
                                                      0.002),
                                          decoration: BoxDecoration(
                                              // color:  Colors.green[100]
                                              ),
                                          child: Card(
                                            elevation: 2,
                                            // shadowColor: Colors.grey,
                                            shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(8)),
                                            child: Slidable(
                                              key: const ValueKey(0),
                                              enabled: context
                                                          .read<
                                                              Newdespatchcontrollerjco>()
                                                          .seconddespatchJcoScanModelList[
                                                              index]
                                                          .isdone ==
                                                      false
                                                  ? false
                                                  : true,
                                              endActionPane: ActionPane(
                                                  motion: StretchMotion(),
                                                  //  dismissible: DismissiblePane(onDismissed: () {}),
                                                  children: context
                                                              .read<
                                                                  Newdespatchcontrollerjco>()
                                                              .seconddespatchJcoScanModelList[
                                                                  index]
                                                              .isdone ==
                                                          false
                                                      ? []
                                                      : [
                                                          SlidableAction(
                                                            //  flex: 1,
                                                            spacing: 6,
                                                            onPressed: ((context) {
                                                              context
                                                                  .read<
                                                                      Newdespatchcontrollerjco>()
                                                                  .deleteparticular(context
                                                                      .read<
                                                                          Newdespatchcontrollerjco>()
                                                                      .seconddespatchJcoScanModelList[index]);
                                                            }),
                                                            backgroundColor:
                                                                Colors.red,
                                                            icon: Icons.delete,
                                                            label: 'Delete',
                                                            foregroundColor:
                                                                Colors.white,
                                                            // padding: EdgeInsets.all(20),
                                                          ),
                                                        ]),
                                              child: Container(
                                                padding: EdgeInsets.symmetric(
                                                    horizontal:
                                                        Screens.width(context) *
                                                            0.02,
                                                    vertical: Screens.padingHeight(
                                                            context) *
                                                        0.015),
                                                decoration: BoxDecoration(
                                                  // color: Colors.green[200],
                                                  color: context
                                                              .watch<
                                                                  Newdespatchcontrollerjco>()
                                                              .seconddespatchJcoScanModelList[
                                                                  index]
                                                              .isdone ==
                                                          true
                                                      ? Colors.green
                                                          .withOpacity(0.12)
                                                      : theme.primaryColor
                                                          .withOpacity(0.06),
                                                  borderRadius:
                                                      BorderRadius.circular(5),
                                                  // border: Border.all(
                                                  //     color: Colors.black26)
                                                ),
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Container(
                                                          width: Screens.width(
                                                                  context) *
                                                              0.7,
                                                          child: Text(
                                                            "${context.read<Newdespatchcontrollerjco>().seconddespatchJcoScanModelList[index].ItemCode}",
                                                            style: theme.textTheme
                                                                .bodyMedium!
                                                                .copyWith(
                                                                    fontSize: 13,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    color: theme
                                                                        .primaryColor),
                                                          ),
                                                        ),
                                                        Container(
                                                          child: context
                                                                      .watch<
                                                                          Newdespatchcontrollerjco>()
                                                                      .seconddespatchJcoScanModelList[
                                                                          index]
                                                                      .isdone ==
                                                                  true
                                                              ? Icon(
                                                                  Icons
                                                                      .check_circle,
                                                                  size: 20,
                                                                  color:
                                                                      Colors.green,
                                                                )
                                                              : Text(""),
                                                        ),
                                                      ],
                                                    ),
                                                    SizedBox(
                                                      height: Screens.padingHeight(
                                                              context) *
                                                          0.005,
                                                    ),
                                                    Container(
                                                      width:
                                                          Screens.width(context) *
                                                              0.8,
                                                      child: Text(
                                                        "${context.read<Newdespatchcontrollerjco>().seconddespatchJcoScanModelList[index].ItemDescription}",
                                                        style: theme
                                                            .textTheme.bodyMedium!
                                                            .copyWith(
                                                                fontSize: 13,
                                                                fontWeight:
                                                                    FontWeight.w600,
                                                                color: theme
                                                                    .primaryColor),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      height: Screens.padingHeight(
                                                              context) *
                                                          0.005,
                                                    ),
                                                    Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Container(
                                                          width: Screens.width(
                                                                  context) *
                                                              0.4,
                                                          child: Text(
                                                            "Driver Name",
                                                            style: theme.textTheme
                                                                .bodyMedium!
                                                                .copyWith(
                                                                    fontSize: 13,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    color: Colors
                                                                        .grey),
                                                          ),
                                                        ),
                                                        Container(
                                                          alignment:
                                                              Alignment.centerRight,
                                                          width: Screens.width(
                                                                  context) *
                                                              0.4,
                                                          child: Text(
                                                            "Driver Contact",
                                                            style: theme.textTheme
                                                                .bodyMedium!
                                                                .copyWith(
                                                                    fontSize: 13,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    color: Colors
                                                                        .grey),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Container(
                                                          width: Screens.width(
                                                                  context) *
                                                              0.4,
                                                          child: Text(
                                                            "${context.read<Newdespatchcontrollerjco>().seconddespatchJcoScanModelList[index].DriverName}",
                                                            style: theme.textTheme
                                                                .bodyMedium!
                                                                .copyWith(
                                                                    fontSize: 13,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    color: theme
                                                                        .primaryColor),
                                                          ),
                                                        ),
                                                        Container(
                                                          alignment:
                                                              Alignment.centerRight,
                                                          width: Screens.width(
                                                                  context) *
                                                              0.4,
                                                          child: Text(
                                                            "${context.read<Newdespatchcontrollerjco>().seconddespatchJcoScanModelList[index].DriverContactNo}",
                                                            style: theme.textTheme
                                                                .bodyMedium!
                                                                .copyWith(
                                                                    fontSize: 13,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    color: theme
                                                                        .primaryColor),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    SizedBox(
                                                      height: Screens.padingHeight(
                                                              context) *
                                                          0.005,
                                                    ),
                                                    Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Container(
                                                          constraints: BoxConstraints(
                                                              maxWidth:
                                                                  Screens.width(
                                                                          context) *
                                                                      0.4),
                                                          padding:
                                                              EdgeInsets.all(2),
                                                          decoration: BoxDecoration(
                                                              color: Colors.purple
                                                                  .withOpacity(0.1),
                                                              borderRadius:
                                                                  BorderRadius.all(
                                                                      Radius
                                                                          .circular(
                                                                              8))),
                                                          child: Text(
                                                            "${context.read<Newdespatchcontrollerjco>().seconddespatchJcoScanModelList[index].SerialNo}",
                                                            style: theme.textTheme
                                                                .bodyMedium!
                                                                .copyWith(
                                                                    fontSize: 13,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    color: theme
                                                                        .primaryColor),
                                                          ),
                                                        ),
                                                        Container(
                                                          // alignment:
                                                          //     Alignment.centerRight,
                                                          constraints: BoxConstraints(
                                                              maxWidth:
                                                                  Screens.width(
                                                                          context) *
                                                                      0.4),
                                                          padding:
                                                              EdgeInsets.all(3),
                                                          decoration: BoxDecoration(
                                                              color: Colors.purple
                                                                  .withOpacity(0.1),
                                                              borderRadius:
                                                                  BorderRadius.all(
                                                                      Radius
                                                                          .circular(
                                                                              8))),
                                                          child: Text(
                                                            "${context.read<Newdespatchcontrollerjco>().seconddespatchJcoScanModelList[index].QRCode}",
                                                            style: theme.textTheme
                                                                .bodyMedium!
                                                                .copyWith(
                                                                    fontSize: 13,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    color: theme
                                                                        .primaryColor),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        );
                                      })
                                  : Center(
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          context
                                                      .watch<
                                                          Newdespatchcontrollerjco>()
                                                      .secondlottie!
                                                      .isNotEmpty &&
                                                  context
                                                      .watch<
                                                          Newdespatchcontrollerjco>()
                                                      .secondlottie!
                                                      .contains(".png")
                                              ? InkWell(
                                                  onTap: () {
                                                    // HelperFunctions.clearCheckedOnBoardSharedPref();
                                                    // HelperFunctions.clearUserLoggedInSharedPref();
                                                  },
                                                  child: Image.asset(
                                                      '${context.watch<Newdespatchcontrollerjco>().secondlottie}',
                                                      height: Screens.padingHeight(
                                                              context) *
                                                          0.2,
                                                      width:
                                                          Screens.width(context) *
                                                              0.4),
                                                )
                                              : Container(),
                                          Text(
                                              "${context.read<Newdespatchcontrollerjco>().secondexception}"),
                                        ],
                                      ),
                                    )),
                  SizedBox(
                    height: Screens.padingHeight(context) * 0.01,
                  ),
                  Container(
                    width: Screens.width(context),
                    height: Screens.padingHeight(context)*0.05,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          foregroundColor: context.read<Newdespatchcontrollerjco>().checkfinal() ==false?Colors.grey[300]:theme.primaryColor,
                        backgroundColor: context.read<Newdespatchcontrollerjco>().checkfinal() ==false?Colors.grey[300]:theme.primaryColor
                        ),
                          onPressed: context.read<Newdespatchcontrollerjco>().checkfinal() ==false?(){}: () {
                            setState(() {
                             context.read<Newdespatchcontrollerjco>(). validatefinal(context);
                            });
                          },
                          child:context.watch<Newdespatchcontrollerjco>(). finalloading == true
                                  ? SpinKitThreeBounce(
                                      size: Screens.width(context) * 0.03,
                                      color: Colors.white,
                                    )
                                  :Text(
                            "Submit",
                            style: theme.textTheme.bodyMedium!
                                .copyWith(color: Colors.white),
                          ))),
                            SizedBox(
                    height: Screens.padingHeight(context) * 0.01,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
