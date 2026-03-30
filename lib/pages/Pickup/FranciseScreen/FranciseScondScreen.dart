import 'package:WareSmart/constant/Screen.dart';
import 'package:WareSmart/constant/constantRoutes.dart';
import 'package:WareSmart/constant/testStyle.dart';
import 'package:WareSmart/controller/pickupcontroller/Pickupcontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

class FranciseSecondPage extends StatefulWidget {
  const FranciseSecondPage({super.key});

  @override
  State<FranciseSecondPage> createState() => _FranciseSecondPageState();
}

class _FranciseSecondPageState extends State<FranciseSecondPage> {
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timestamp) {
      setState(() {
        context.read<PickupController>().checkselectfrncise();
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
      Get.offAllNamed(ConstantRoutes.francisefirstpage);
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
          title: Text("Pickup Details"),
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
                context.read<PickupController>().filterlinesList != null &&
                        context
                            .read<PickupController>()
                            .filterlinesList
                            .isNotEmpty
                    ? Container(
                        child: Text(
                          "Customer:${context.read<PickupController>().filterlinesList[0].CustomerName}",
                          //  ${grpDetails[0].NumAtCard}",
                          style: TextStyles.headline(context),
                        ),
                      )
                    : Container(),
                context.read<PickupController>().filterlinesList != null &&
                        context
                            .read<PickupController>()
                            .filterlinesList
                            .isNotEmpty
                    ? Container(
                        child: Text(
                          "Doc Entry: ${context.read<PickupController>().filterlinesList[0].DocEntry}",
                          //  ${grpDetails[0].NumAtCard}",
                          style: TextStyles.headline2(context),
                        ),
                      )
                    : Container(),
                SizedBox(
                  height: Screens.padingHeight(context) * 0.01,
                ),
                Expanded(
                    child: context
                                    .watch<PickupController>()
                                    .francisesecondloading ==
                                true &&
                            context
                                .read<PickupController>()
                                .filterlinesList
                                .isEmpty
                        ? Center(
                            child: CircularProgressIndicator(),
                          )
                        : context
                                        .watch<PickupController>()
                                        .francisesecondloading ==
                                    false &&
                                context
                                    .read<PickupController>()
                                    .filterlinesList
                                    .isEmpty
                            ? Center(
                                child: Text("No data..!!"),
                              )
                            : ListView.builder(
                                shrinkWrap: true,
                                itemCount: context
                                    .read<PickupController>()
                                    .filterlinesList
                                    .length,
                                itemBuilder: (context, index) {
                                  return Padding(
                                    padding: EdgeInsets.only(
                                        top: Screens.width(context) * 0.01,
                                        left: Screens.width(context) * 0.01,
                                        bottom: Screens.width(context) * 0.01),
                                    child: InkWell(
                                      onTap: () {
                                        setState(() {
                                          
      
                                         context
                                    .read<PickupController>()
                                    . francisesecondpageclicked(context
                                    .read<PickupController>()
                                    .filterlinesList[index]);
                                        });
                                      },
                                      child: Card(
                                        elevation: 2,
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(8)),
                                        child: Container(
                                          width: Screens.width(context),
                                          padding: EdgeInsets.only(
                                              left: Screens.width(context) * 0.02,
                                              right:
                                                  Screens.width(context) * 0.02,
                                              top: Screens.padingHeight(context) *
                                                  0.02,
                                              bottom:
                                                  Screens.padingHeight(context) *
                                                      0.02),
                                          decoration: BoxDecoration(
                                              color: theme.primaryColor
                                                  .withOpacity(0.06),
                                              // color: Colors.grey[200],
                                              // border: Border.all(
                                              //     // color:
                                              //     //     Colors.black26
                                              //         ),
                                              borderRadius:
                                                  BorderRadius.circular(5)),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                children: [
                                                  Container(
                                                    alignment:
                                                        Alignment.centerLeft,
                                                    width:
                                                        Screens.width(context) *
                                                            0.4,
                                                    child: Text(
                                                      "DocNum",
                                                      style: theme
                                                          .textTheme.bodyMedium!
                                                          .copyWith(
                                                              fontWeight:
                                                                  FontWeight.w600,
                                                              fontSize: 12,
                                                              color: Colors.grey),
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
                                                    width:
                                                        Screens.width(context) *
                                                            0.4,
                                                    child: Text(
                                                      "${context.read<PickupController>().filterlinesList[index].DocNumber}",
                                                      style: theme
                                                          .textTheme.bodyMedium!
                                                          .copyWith(
                                                              fontWeight:
                                                                  FontWeight.w600,
                                                              fontSize: 14),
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
                                                    alignment:
                                                        Alignment.centerLeft,
                                                    width:
                                                        Screens.width(context) *
                                                            0.4,
                                                    child: Text(
                                                      "Item Code",
                                                      style: theme
                                                          .textTheme.bodyMedium!
                                                          .copyWith(
                                                              fontWeight:
                                                                  FontWeight.w600,
                                                              fontSize: 12,
                                                              color: Colors.grey),
                                                    ),
                                                  ),
                                                  Container(
                                                    alignment:
                                                        Alignment.centerRight,
                                                    width:
                                                        Screens.width(context) *
                                                            0.4,
                                                    child: Text(
                                                      "Item Name",
                                                      style: theme
                                                          .textTheme.bodyMedium!
                                                          .copyWith(
                                                              fontWeight:
                                                                  FontWeight.w600,
                                                              fontSize: 12,
                                                              color: Colors.grey),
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
                                                    width:
                                                        Screens.width(context) *
                                                            0.4,
                                                    child: Text(
                                                      "${context.read<PickupController>().filterlinesList[index].ItemCode}",
                                                      style: theme
                                                          .textTheme.bodyMedium!
                                                          .copyWith(
                                                              fontWeight:
                                                                  FontWeight.w600,
                                                              fontSize: 14),
                                                    ),
                                                  ),
                                                  Container(
                                                    alignment:
                                                        Alignment.centerRight,
                                                    width:
                                                        Screens.width(context) *
                                                            0.4,
                                                           
                                                    child: Text(
                                                      "${context.read<PickupController>().filterlinesList[index].ItemName}",
                                                      textAlign: TextAlign.end,
                                                      style: theme
                                                          .textTheme.bodyMedium!
                                                          .copyWith(
                                                              fontWeight:
                                                                  FontWeight.w600,
                                                              fontSize: 14),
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
                                                    alignment:
                                                        Alignment.centerLeft,
                                                    width:
                                                        Screens.width(context) *
                                                            0.4,
                                                            
                                                    child: Text(
                                                      "QR Code",
                                                      style: theme
                                                          .textTheme.bodyMedium!
                                                          .copyWith(
                                                              fontWeight:
                                                                  FontWeight.w600,
                                                              fontSize: 12,
                                                              color: Colors.grey),
                                                    ),
                                                  ),
                                                  Container(
                                                    alignment:
                                                        Alignment.centerRight,
                                                    width:
                                                        Screens.width(context) *
                                                            0.4,
                                                    child: Text(
                                                      "Qty",
                                                      style: theme
                                                          .textTheme.bodyMedium!
                                                          .copyWith(
                                                              fontWeight:
                                                                  FontWeight.w600,
                                                              fontSize: 12,
                                                              color: Colors.grey),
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
                                                      maxWidth: Screens.width(context) *
                                                            0.4,
                                                    ),
                                                    padding: EdgeInsets.symmetric(
                                                      horizontal: 4,
                                                    ),
                                                    // width:
                                                        
                                                             decoration: BoxDecoration(
                                                               color: Colors.blueAccent
                                                                          .withOpacity(0.1),
                                                            ),
                                                    child: Text(
                                                      "${context.read<PickupController>().filterlinesList[index].QRCode}",
                                                      style: theme
                                                          .textTheme.bodyMedium!
                                                          .copyWith(
                                                              fontWeight:
                                                                  FontWeight.w600,
                                                              fontSize: 14),
                                                    ),
                                                  ),
                                                  Container(
                                                    alignment:
                                                        Alignment.centerRight,
                                                    width:
                                                        Screens.width(context) *
                                                            0.4,
                                                    child: Text(
                                                      "${context.read<PickupController>().filterlinesList[index].Total_Line_Order_Qty}",
                                                      style: theme
                                                          .textTheme.bodyMedium!
                                                          .copyWith(
                                                              fontWeight:
                                                                  FontWeight.w600,
                                                              fontSize: 14),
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
                                }))
              ],
            ),
          ),
        ),
      ),
    );
  }
}
