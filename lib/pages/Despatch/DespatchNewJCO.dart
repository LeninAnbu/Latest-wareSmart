import 'dart:developer';
import 'dart:io';

import 'package:WareSmart/constant/Screen.dart';
import 'package:WareSmart/constant/config.dart';
import 'package:WareSmart/constant/constantRoutes.dart';
import 'package:WareSmart/controller/DespatchController/NewDespatchControllerJco.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

class NewDespatchJco extends StatefulWidget {
  const NewDespatchJco({super.key});

  @override
  State<NewDespatchJco> createState() => _NewDespatchJcoState();
}

class _NewDespatchJcoState extends State<NewDespatchJco> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<Newdespatchcontrollerjco>().init();
    });
  }

  DateTime? currentBackPressTime;
  Future<bool> onbackpress() {
    DateTime now = DateTime.now();

    if (currentBackPressTime == null ||
        now.difference(currentBackPressTime!) > Duration(seconds: 2)) {
      currentBackPressTime = now;
      print("object");
      Get.offAllNamed(ConstantRoutes.despatchmain);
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
        body: GestureDetector(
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
                SizedBox(
                  height: Screens.padingHeight(context) * 0.01,
                ),
                Expanded(
                    child: context.watch<Newdespatchcontrollerjco>().isloading ==
                                false &&
                            context
                                .read<Newdespatchcontrollerjco>()
                                .exception!
                                .isEmpty &&
                            context
                                .read<Newdespatchcontrollerjco>()
                                .despatchJcoModelList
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
                        : context.watch<Newdespatchcontrollerjco>().isloading ==
                                    true &&
                                context
                                    .read<Newdespatchcontrollerjco>()
                                    .exception!
                                    .isEmpty &&
                                context
                                    .read<Newdespatchcontrollerjco>()
                                    .despatchJcoModelList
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
                                            .isloading ==
                                        false &&
                                    context
                                        .read<Newdespatchcontrollerjco>()
                                        .exception!
                                        .isEmpty &&
                                    context
                                        .read<Newdespatchcontrollerjco>()
                                        .despatchJcoModelList
                                        .isNotEmpty
                                ? ListView.builder(
                                    itemCount: context
                                        .read<Newdespatchcontrollerjco>()
                                        .despatchJcoModelList
                                        .length,
                                    itemBuilder: (context, index) {
                                      return Container(
                                        padding: EdgeInsets.symmetric(
                                            vertical:
                                                Screens.padingHeight(context) *
                                                    0.002),
                                        child: InkWell(
                                          onTap: () {
                                            setState(() {
                                              context.read<Newdespatchcontrollerjco>().listonclicked(context
                                        .read<Newdespatchcontrollerjco>()
                                        .despatchJcoModelList[index]);
                                            });
      
                                          },
                                          child: Card(
                                            elevation: 2,
                                            // shadowColor: Colors.grey,
                                            shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(8)),
                                            child: Container(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal:
                                                      Screens.width(context) *
                                                          0.02,
                                                  vertical: Screens.padingHeight(
                                                          context) *
                                                      0.01),
                                              decoration: BoxDecoration(
                                                color: theme.primaryColor
                                                    .withOpacity(0.06),
                                                borderRadius:
                                                    BorderRadius.circular(5),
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
                                                            0.4,
                                                        child: Text(
                                                          "Trip Number",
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
                                                          "Vehicle No",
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
                                                  SizedBox(
                                                    height: Screens.padingHeight(
                                                            context) *
                                                        0.001,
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
                                                          "${context.read<Newdespatchcontrollerjco>().despatchJcoModelList[index].TripNumber}",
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
                                                          "${context.read<Newdespatchcontrollerjco>().despatchJcoModelList[index].VehicleNo}",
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
                                                        0.01,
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
                                                  SizedBox(
                                                    height: Screens.padingHeight(
                                                            context) *
                                                        0.001,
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
                                                          "${context.read<Newdespatchcontrollerjco>().despatchJcoModelList[index].DriverName}",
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
                                                          "${context.read<Newdespatchcontrollerjco>().despatchJcoModelList[index].DriverContactNo}",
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
                                                        0.01,
                                                  ),
                                                  Container(
                                                    width:
                                                        Screens.width(context) *
                                                            0.6,
                                                    child: Text(
                                                      "Trip Date : ${Config.alignexpiry222(context.read<Newdespatchcontrollerjco>().despatchJcoModelList[index].TripDate.toString())}",
                                                      style: theme
                                                          .textTheme.bodyMedium!
                                                          .copyWith(
                                                              fontSize: 12,
                                                              fontWeight:
                                                                  FontWeight.bold,
                                                              color: Colors.grey),
                                                    ),
                                                  )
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
                                                    .lottie!
                                                    .isNotEmpty &&
                                                context
                                                    .watch<
                                                        Newdespatchcontrollerjco>()
                                                    .lottie!
                                                    .contains(".png")
                                            ? InkWell(
                                                onTap: () {
                                                  // HelperFunctions.clearCheckedOnBoardSharedPref();
                                                  // HelperFunctions.clearUserLoggedInSharedPref();
                                                },
                                                child: Image.asset(
                                                    '${context.watch<Newdespatchcontrollerjco>().lottie}',
                                                    height: Screens.padingHeight(
                                                            context) *
                                                        0.2,
                                                    width:
                                                        Screens.width(context) *
                                                            0.4),
                                              )
                                            : Container(),
                                        Text(
                                            "${context.read<Newdespatchcontrollerjco>().exception}"),
                                      ],
                                    ),
                                  ))
              ],
            ),
          ),
        ),
      ),
    );
  }
}
