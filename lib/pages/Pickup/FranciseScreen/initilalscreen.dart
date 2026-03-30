import 'package:WareSmart/constant/Screen.dart';
import 'package:WareSmart/constant/constantRoutes.dart';
import 'package:WareSmart/constant/testStyle.dart';
import 'package:WareSmart/controller/pickupcontroller/Pickupcontroller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

class Francisefirstpage extends StatefulWidget {
  const Francisefirstpage({super.key});

  @override
  State<Francisefirstpage> createState() => _FrancisefirstpageState();
}

class _FrancisefirstpageState extends State<Francisefirstpage> {
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timestamp) {
      setState(() {
         context.read<PickupController>(). mycontroller[41].clear();
        context.read<PickupController>().callfranciseApi();
      });
    });
  }

  DateTime? currentBackPressTime;
  Future<bool> onbackpress() {
    DateTime now = DateTime.now();

    if (currentBackPressTime == null ||
        now.difference(currentBackPressTime!) > Duration(seconds: 2)) {
      currentBackPressTime = now;
      print("object");
      Get.offAllNamed(ConstantRoutes.pickupmain);
      return Future.value(false);
    } else {
      return Future.value(true);
    }
  }

  int? sliding = 0;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return PopScope(
       canPop: false,
      onPopInvoked: (bool didpop) {
        if (didpop) return;
        onbackpress();
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          centerTitle: true,
          leading: InkWell(onTap: onbackpress, child: Icon(Icons.arrow_back)),
          title: Text("Pickup"),
          automaticallyImplyLeading: false,
        ),
        body: SafeArea(
          child: Container(
            width: Screens.width(context),
            height: Screens.fullHeight(context),
            decoration: BoxDecoration(color: Colors.grey.shade100),
            child: Column(
              children: [
                SizedBox(
                  height: Screens.padingHeight(context) * 0.01,
                ),
                Container(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        alignment: Alignment.center,
                        child: CupertinoSlidingSegmentedControl(
                            backgroundColor: Color(0xFFcbd7e0),
                            padding: const EdgeInsets.all(3),
                            thumbColor: Colors.white,
                            children: {
                              0: Container(
                                alignment: Alignment.center,
                                width: Screens.width(context) * 0.3,
                                padding: const EdgeInsets.symmetric(
                                    vertical: 7, horizontal: 5),
                                child: Text(
                                  "Darling",
                                  style: theme.textTheme.bodyMedium!.copyWith(
                                      fontWeight: FontWeight.w600,
                                      color: theme.colorScheme.primary),
                                ),
                              ),
                              1: Container(
                                alignment: Alignment.center,
                                width: Screens.width(context) * 0.3,
                                padding: const EdgeInsets.symmetric(
                                    vertical: 7, horizontal: 5),
                                child: Text(
                                  "Supreme",
                                  style: theme.textTheme.bodyMedium!.copyWith(
                                      fontWeight: FontWeight.w600,
                                      color: theme.colorScheme.primary),
                                ),
                              )
                            },
                            groupValue: sliding,
                            onValueChanged: (int? newvalue) {
                              setState(() {
                                sliding = newvalue;
                              });
                            }),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: Screens.padingHeight(context) * 0.01,
                ),
                 Container(
                                        height:
                                            Screens.padingHeight(context) * 0.05,
                                            width: Screens.width(context)*0.9,
                                        decoration: BoxDecoration(
                                          color: Colors.grey[300],
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                        child: TextFormField(
                                          controller: context
                                              .watch<PickupController>()
                                              .mycontroller[41],
                                          style: TextStyles.bodytext2(context),
                                          onChanged:  sliding == 0? (v) {
                                            setState(() {
                                              
                                              context
                                                  .read<PickupController>()
                                                  .filterserach1(v);
                                            });
                                          }:(v) {
                                            setState(() {
                                              
                                              context
                                                  .read<PickupController>()
                                                  .filterserach2(v);
                                            });
                                          },
                                          decoration: InputDecoration(
                                            hintText: 'Search Here!!..',
                                            // AppLocalizations.of(context)!
                                            //     .search_sales_quot,
                                            enabledBorder: InputBorder.none,
                                            focusedBorder: InputBorder.none,
                                            prefixIcon: IconButton(
                                              icon: const Icon(Icons.search),
                                              onPressed: () {
                                                FocusScopeNode focus =
                                                    FocusScope.of(context);
                                                if (!focus.hasPrimaryFocus) {
                                                  focus.unfocus();
                                                }
                                              }, //
                                              color: theme.primaryColor,
                                            ),
                                            contentPadding:
                                                const EdgeInsets.symmetric(
                                              vertical: 15,
                                              horizontal: 5,
                                            ),
                                          ),
                                        ),
                                      ),
                                         SizedBox(
                  height: Screens.padingHeight(context) * 0.01,
                ),
                sliding == 0
                    ? Expanded(
                        child: Container(
                        child: context
                                        .watch<PickupController>()
                                        .franciseloading ==
                                    true &&
                                context
                                        .read<PickupController>()
                                        .franciseexception ==
                                    '' &&
                                context
                                    .read<PickupController>()
                                    .headerList
                                    .isEmpty
                            ? Container(
                                height: Screens.padingHeight(context) * 0.5,
                                width: Screens.width(context),
                                child: Center(
                                  child: CircularProgressIndicator(),
                                ),
                              )
                            : context.watch<PickupController>().franciseloading ==
                                        false &&
                                    context
                                            .read<PickupController>()
                                            .franciseexception !=
                                        ''
                                ? Container(
                                    height: Screens.padingHeight(context) * 0.5,
                                    width: Screens.width(context),
                                    child: Center(
                                      child: Text(
                                          "${context.read<PickupController>().franciseexception}"),
                                    ),
                                  )
                                :context
                                        .read<PickupController>()
                                        .finalfilterDarlingheaderList
                                        .isEmpty
                                    ? Container(
                                        height:
                                            Screens.padingHeight(context) * 0.5,
                                        child: Center(
                                          child: Text("No data..!!"),
                                        ),
                                      )
                                    : ListView.builder(
                                    shrinkWrap: true,
                                    itemCount: context
                                        .read<PickupController>()
                                        .finalfilterDarlingheaderList
                                        .length,
                                    itemBuilder: (context, index) {
                                      return Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal:
                                                Screens.width(context) * 0.02,
                                            vertical:
                                                Screens.padingHeight(context) *
                                                    0.001),
                                        child: InkWell(
                                          onTap: () {
                                            setState(() {
                                              context
                                                  .read<PickupController>()
                                                  .headerList22 = null;
                                              context
                                                      .read<PickupController>()
                                                      .headerList22 =
                                                  context
                                                          .read<PickupController>()
                                                          .finalfilterDarlingheaderList[
                                                      index];
                                              Get.toNamed(ConstantRoutes
                                                  .francisesecondpage);
                                            });
                                          },
                                          child: Card(
                                              elevation: 2,
                                              shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(8)),
                                              child: Container(
                                                decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(8)),
                                                padding: EdgeInsets.symmetric(
                                                    horizontal:
                                                        Screens.width(context) *
                                                            0.02,
                                                    vertical:
                                                        Screens.padingHeight(
                                                                context) *
                                                            0.01),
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
                                                            "DocEntry",
                                                            style: theme.textTheme
                                                                .bodyMedium!
                                                                .copyWith(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontSize: 12,
                                                                    color: Colors
                                                                        .grey),
                                                          ),
                                                        ),
                                                        Container(
                                                          alignment: Alignment
                                                              .centerRight,
                                                          width: Screens.width(
                                                                  context) *
                                                              0.4,
                                                          child: Text(
                                                            "DocNum",
                                                            style: theme.textTheme
                                                                .bodyMedium!
                                                                .copyWith(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontSize: 12,
                                                                    color: Colors
                                                                        .grey),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    SizedBox(
                                                      height:
                                                          Screens.padingHeight(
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
                                                            "${context.read<PickupController>().finalfilterDarlingheaderList[index].DocEntry}",
                                                            style: theme.textTheme
                                                                .bodyMedium!
                                                                .copyWith(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontSize: 14),
                                                          ),
                                                        ),
                                                        Container(
                                                          alignment: Alignment
                                                              .centerRight,
                                                          width: Screens.width(
                                                                  context) *
                                                              0.4,
                                                          child: Text(
                                                            "${context.read<PickupController>().finalfilterDarlingheaderList[index].DocNumber}",
                                                            style: theme.textTheme
                                                                .bodyMedium!
                                                                .copyWith(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontSize: 14),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    SizedBox(
                                                      height:
                                                          Screens.padingHeight(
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
                                                              0.2,
                                                          child: Text(
                                                            "Customer Code",
                                                            style: theme.textTheme
                                                                .bodyMedium!
                                                                .copyWith(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontSize: 12,
                                                                    color: Colors
                                                                        .grey),
                                                          ),
                                                        ),
                                                        Container(
                                                          alignment: Alignment
                                                              .centerRight,
                                                          width: Screens.width(
                                                                  context) *
                                                              0.6,
                                                          child: Text(
                                                            "Customer Name",
                                                            style: theme.textTheme
                                                                .bodyMedium!
                                                                .copyWith(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontSize: 12,
                                                                    color: Colors
                                                                        .grey),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    SizedBox(
                                                      height:
                                                          Screens.padingHeight(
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
                                                              0.2,
                                                          child: Text(
                                                            "${context.read<PickupController>().finalfilterDarlingheaderList[index].CustomerCode}",
                                                            style: theme.textTheme
                                                                .bodyMedium!
                                                                .copyWith(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontSize: 14),
                                                          ),
                                                        ),
                                                        Container(
                                                          alignment: Alignment
                                                              .centerRight,
                                                          width: Screens.width(
                                                                  context) *
                                                              0.6,
                                                          child: Text(
                                                            "${context.read<PickupController>().finalfilterDarlingheaderList[index].CustomerName}",
                                                            style: theme.textTheme
                                                                .bodyMedium!
                                                                .copyWith(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontSize: 14),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    SizedBox(
                                                      height:
                                                          Screens.padingHeight(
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
                                                            "Order Number",
                                                            style: theme.textTheme
                                                                .bodyMedium!
                                                                .copyWith(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontSize: 12,
                                                                    color: Colors
                                                                        .grey),
                                                          ),
                                                        ),
                                                        //     Container(
      
                                                        //       alignment: Alignment.centerRight,
                                                        // width: Screens.width(context)*0.4,
                                                        //       child: Text(
                                                        //         "Customer Name",
                                                        //         style: theme.textTheme
                                                        //             .bodyMedium!
                                                        //             .copyWith(
                                                        //                 fontWeight:
                                                        //                     FontWeight
                                                        //                         .w600,
                                                        //                 fontSize: 12,
                                                        //                 color: Colors
                                                        //                     .grey),
                                                        //       ),
                                                        //     ),
                                                      ],
                                                    ),
                                                    SizedBox(
                                                      height:
                                                          Screens.padingHeight(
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
                                                            "${context.read<PickupController>().finalfilterDarlingheaderList[index].OrderNum}",
                                                            style: theme.textTheme
                                                                .bodyMedium!
                                                                .copyWith(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontSize: 14),
                                                          ),
                                                        ),
                                                        // Container(
                                                        //   alignment: Alignment.centerRight,
                                                        //     width: Screens.width(context)*0.4,
                                                        //   child: Text(
                                                        //     "${context.read<PickupController>().finalfilterDarlingheaderList[index].CustomerName}",
                                                        //     style: theme.textTheme
                                                        //         .bodyMedium!
                                                        //         .copyWith(
                                                        //             fontWeight:
                                                        //                 FontWeight
                                                        //                     .w600,
                                                        //             fontSize: 14),
                                                        //   ),
                                                        // ),
                                                      ],
                                                    ),
                                                    SizedBox(
                                                      height:
                                                          Screens.padingHeight(
                                                                  context) *
                                                              0.01,
                                                    ),
                                                  ],
                                                ),
                                              )),
                                        ),
                                      );
                                    }),
                      ))
                    : Container(
                        child: context
                                        .watch<PickupController>()
                                        .franciseloading ==
                                    true &&
                                context
                                        .read<PickupController>()
                                        .franciseexception ==
                                    '' &&
                                context
                                    .read<PickupController>()
                                    .headerList
                                    .isEmpty
                            ? Container(
                                height: Screens.padingHeight(context) * 0.5,
                                width: Screens.width(context),
                                child: Center(
                                  child: CircularProgressIndicator(),
                                ),
                              )
                            : context.watch<PickupController>().franciseloading ==
                                        false &&
                                    context
                                            .read<PickupController>()
                                            .franciseexception !=
                                        ''
                                ? Container(
                                    height: Screens.padingHeight(context) * 0.5,
                                    width: Screens.width(context),
                                    child: Center(
                                      child: Text(
                                          "${context.read<PickupController>().franciseexception}"),
                                    ),
                                  )
                                : context
                                        .read<PickupController>()
                                        .finalfiltersupremeheaderList
                                        .isEmpty
                                    ? Container(
                                        height:
                                            Screens.padingHeight(context) * 0.5,
                                        child: Center(
                                          child: Text("No data..!!"),
                                        ),
                                      )
                                    : Expanded(
                                     
                                      child: ListView.builder(
                                          shrinkWrap: true,
                                          itemCount: context
                                              .read<PickupController>()
                                              .finalfiltersupremeheaderList
                                              .length,
                                          itemBuilder: (context, index) {
                                            return InkWell(
                                              onTap: () {
                                                setState(() {
                                              context
                                                  .read<PickupController>()
                                                  .headerList22 = null;
                                              context
                                                      .read<PickupController>()
                                                      .headerList22 =
                                                  context
                                                          .read<PickupController>()
                                                          .finalfiltersupremeheaderList[
                                                      index];
                                              Get.toNamed(ConstantRoutes
                                                  .francisesecondpage);
                                            });
                                              },
                                              child: Container(
                                                padding: EdgeInsets.symmetric(
                                                    horizontal:
                                                        Screens.width(context) *
                                                            0.02,
                                                    vertical: Screens.padingHeight(
                                                            context) *
                                                        0.001),
                                                child: Card(
                                                    elevation: 2,
                                                    shape: RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                                8)),
                                                    child: Container(
                                                      decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                  8)),
                                                      padding: EdgeInsets.symmetric(
                                                          horizontal: Screens.width(
                                                                  context) *
                                                              0.02,
                                                          vertical:
                                                              Screens.padingHeight(
                                                                      context) *
                                                                  0.01),
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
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
                                                                  "DocEntry",
                                                                  style: theme
                                                                      .textTheme
                                                                      .bodyMedium!
                                                                      .copyWith(
                                                                          fontWeight:
                                                                              FontWeight
                                                                                  .w600,
                                                                          fontSize:
                                                                              12,
                                                                          color: Colors
                                                                              .grey),
                                                                ),
                                                              ),
                                                              Container(
                                                                alignment: Alignment
                                                                    .centerRight,
                                                                width: Screens.width(
                                                                        context) *
                                                                    0.4,
                                                                child: Text(
                                                                  "DocNum",
                                                                  style: theme
                                                                      .textTheme
                                                                      .bodyMedium!
                                                                      .copyWith(
                                                                          fontWeight:
                                                                              FontWeight
                                                                                  .w600,
                                                                          fontSize:
                                                                              12,
                                                                          color: Colors
                                                                              .grey),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                          SizedBox(
                                                            height: Screens
                                                                    .padingHeight(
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
                                                                  "${context.read<PickupController>().finalfiltersupremeheaderList[index].DocEntry}",
                                                                  style: theme
                                                                      .textTheme
                                                                      .bodyMedium!
                                                                      .copyWith(
                                                                          fontWeight:
                                                                              FontWeight
                                                                                  .w600,
                                                                          fontSize:
                                                                              14),
                                                                ),
                                                              ),
                                                              Container(
                                                                alignment: Alignment
                                                                    .centerRight,
                                                                width: Screens.width(
                                                                        context) *
                                                                    0.4,
                                                                child: Text(
                                                                  "${context.read<PickupController>().finalfiltersupremeheaderList[index].DocNumber}",
                                                                  style: theme
                                                                      .textTheme
                                                                      .bodyMedium!
                                                                      .copyWith(
                                                                          fontWeight:
                                                                              FontWeight
                                                                                  .w600,
                                                                          fontSize:
                                                                              14),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                          SizedBox(
                                                            height: Screens
                                                                    .padingHeight(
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
                                                                    0.2,
                                                                child: Text(
                                                                  "Customer Code",
                                                                  style: theme
                                                                      .textTheme
                                                                      .bodyMedium!
                                                                      .copyWith(
                                                                          fontWeight:
                                                                              FontWeight
                                                                                  .w600,
                                                                          fontSize:
                                                                              12,
                                                                          color: Colors
                                                                              .grey),
                                                                ),
                                                              ),
                                                              Container(
                                                                alignment: Alignment
                                                                    .centerRight,
                                                                width: Screens.width(
                                                                        context) *
                                                                    0.6,
                                                                child: Text(
                                                                  "Customer Name",
                                                                  style: theme
                                                                      .textTheme
                                                                      .bodyMedium!
                                                                      .copyWith(
                                                                          fontWeight:
                                                                              FontWeight
                                                                                  .w600,
                                                                          fontSize:
                                                                              12,
                                                                          color: Colors
                                                                              .grey),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                          SizedBox(
                                                            height: Screens
                                                                    .padingHeight(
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
                                                                    0.2,
                                                                child: Text(
                                                                  "${context.read<PickupController>().finalfiltersupremeheaderList[index].CustomerCode}",
                                                                  style: theme
                                                                      .textTheme
                                                                      .bodyMedium!
                                                                      .copyWith(
                                                                          fontWeight:
                                                                              FontWeight
                                                                                  .w600,
                                                                          fontSize:
                                                                              14),
                                                                ),
                                                              ),
                                                              Container(
                                                                alignment: Alignment
                                                                    .centerRight,
                                                                width: Screens.width(
                                                                        context) *
                                                                    0.6,
                                                                child: Text(
                                                                  "${context.read<PickupController>().finalfiltersupremeheaderList[index].CustomerName}",
                                                                  style: theme
                                                                      .textTheme
                                                                      .bodyMedium!
                                                                      .copyWith(
                                                                          fontWeight:
                                                                              FontWeight
                                                                                  .w600,
                                                                          fontSize:
                                                                              14),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                          SizedBox(
                                                            height: Screens
                                                                    .padingHeight(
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
                                                                  "Order Number",
                                                                  style: theme
                                                                      .textTheme
                                                                      .bodyMedium!
                                                                      .copyWith(
                                                                          fontWeight:
                                                                              FontWeight
                                                                                  .w600,
                                                                          fontSize:
                                                                              12,
                                                                          color: Colors
                                                                              .grey),
                                                                ),
                                                              ),
                                                              //     Container(
                                      
                                                              //       alignment: Alignment.centerRight,
                                                              // width: Screens.width(context)*0.4,
                                                              //       child: Text(
                                                              //         "Customer Name",
                                                              //         style: theme.textTheme
                                                              //             .bodyMedium!
                                                              //             .copyWith(
                                                              //                 fontWeight:
                                                              //                     FontWeight
                                                              //                         .w600,
                                                              //                 fontSize: 12,
                                                              //                 color: Colors
                                                              //                     .grey),
                                                              //       ),
                                                              //     ),
                                                            ],
                                                          ),
                                                          SizedBox(
                                                            height: Screens
                                                                    .padingHeight(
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
                                                                  "${context.read<PickupController>().finalfiltersupremeheaderList[index].OrderNum}",
                                                                  style: theme
                                                                      .textTheme
                                                                      .bodyMedium!
                                                                      .copyWith(
                                                                          fontWeight:
                                                                              FontWeight
                                                                                  .w600,
                                                                          fontSize:
                                                                              14),
                                                                ),
                                                              ),
                                                              // Container(
                                                              //   alignment: Alignment.centerRight,
                                                              //     width: Screens.width(context)*0.4,
                                                              //   child: Text(
                                                              //     "${context.read<PickupController>().finalfilterDarlingheaderList[index].CustomerName}",
                                                              //     style: theme.textTheme
                                                              //         .bodyMedium!
                                                              //         .copyWith(
                                                              //             fontWeight:
                                                              //                 FontWeight
                                                              //                     .w600,
                                                              //             fontSize: 14),
                                                              //   ),
                                                              // ),
                                                            ],
                                                          ),
                                                          SizedBox(
                                                            height: Screens
                                                                    .padingHeight(
                                                                        context) *
                                                                0.01,
                                                          ),
                                                        ],
                                                      ),
                                                    )),
                                              ),
                                            );
                                          }),
                                    ),
                      )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
