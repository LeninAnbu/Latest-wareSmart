import 'dart:developer';
import 'dart:io';

import 'package:WareSmart/constant/Screen.dart';
import 'package:WareSmart/constant/config.dart';
import 'package:WareSmart/constant/constantRoutes.dart';
import 'package:WareSmart/constant/constantvalues.dart';
import 'package:WareSmart/controller/VehicleInRegController/VehicleInRegController.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

class VehilcleInRegMain extends StatefulWidget {
  const VehilcleInRegMain({super.key});

  @override
  State<VehilcleInRegMain> createState() => _VehilcleInRegMainState();
}

class _VehilcleInRegMainState extends State<VehilcleInRegMain> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<Vehicleinregcontroller>().init();
    });
  }

  DateTime? currentBackPressTime;
  Future<bool> onbackpress() {
    DateTime now = DateTime.now();

    if (currentBackPressTime == null ||
        now.difference(currentBackPressTime!) > Duration(seconds: 2)) {
      currentBackPressTime = now;
      print("object");
      Get.offAllNamed(ConstantRoutes.dashboard);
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
         floatingActionButton: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            FloatingActionButton(
              heroTag: 'bt1',
              onPressed: () {
                
               context.read<Vehicleinregcontroller>().showbottomsheetnew(context);
              },
              child: Icon(Icons.filter_alt),
            ),
            SizedBox(
              height: Screens.padingHeight(context) * 0.01,
            ),
            FloatingActionButton(
              heroTag: 'bt2',
              onPressed: () {
                  Get.offAllNamed(ConstantRoutes.newvehicleinregmain);
              },
              child: Icon(Icons.add),
            ),
          ],
        ),
        body: SafeArea(
            child: GestureDetector(
               behavior: HitTestBehavior.translucent,
                      onHorizontalDragUpdate: (details) {
                        log("message");
                         if(Platform.isIOS){
               print(details.primaryDelta);
                          if (details.primaryDelta! > 6) {
                            setState(() {
                             onbackpress();
                            });
                          }
                         }
                         
                        },
              child: Column(
                        children: [
              Container(
                padding: EdgeInsets.symmetric(
                    horizontal: Screens.width(context) * 0.01,
                    vertical: Screens.width(context) * 0.02),
                decoration: BoxDecoration(
                  color: theme.primaryColor,
                  // border: Border(
                  //     bottom:
                  //         BorderSide(color: Colors.white,)
                  //         )
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: Screens.padingHeight(context) * 0.01,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                            "User     : ${ConstantValues.Usercode} / ${ConstantValues.Whsecode}",
                            style: theme.textTheme.bodyMedium!.copyWith(
                              color: Colors.white,
                            )),
                        Row(
                          children: [
                            Text("Online",
                                style: theme.textTheme.bodyMedium!.copyWith(
                                  color: Colors.white,
                                )),
                            SizedBox(
                              width: Screens.width(context) * 0.02,
                            ),
                            Container(
                              width: Screens.width(context) * 0.04,
                              height: Screens.padingHeight(context) * 0.04,
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle, color: Colors.green),
                            ),
                          ],
                        )
                      ],
                    ),
                    // SizedBox(
                    //   height: Screens.padingHeight(context) * 0.01,
                    // ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Device : ${ConstantValues.constantdevicecode}",
                            style: theme.textTheme.bodyMedium!.copyWith(
                              color: Colors.white,
                            )),
                        Row(
                          children: [
                            Text("Scanner ",
                                style: theme.textTheme.bodyMedium!.copyWith(
                                  color: Colors.white,
                                )),
                            SizedBox(
                              width: Screens.width(context) * 0.02,
                            ),
                            Container(
                              width: Screens.width(context) * 0.04,
                              height: Screens.padingHeight(context) * 0.04,
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle, color: Colors.red),
                            ),
                          ],
                        )
                      ],
                    ),
                    Divider(
                      color: Colors.grey,
                    ),
                    Container(
                      width: Screens.width(context),
                      padding: EdgeInsets.symmetric(
                          horizontal: Screens.width(context) * 0.01,
                          vertical: Screens.width(context) * 0.01),
                      decoration: BoxDecoration(
                          // color: theme.primaryColor,
                          // border: Border(
                          //     bottom:
                          //         BorderSide(color: Colors.grey, width: 2.0))
                          ),
                      child: Text("Vehicle-In Register",
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyMedium!.copyWith(
                              fontSize: 18,
                              color: Colors.white,
                              fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: Screens.padingHeight(context) * 0.01,
              ),
              // Container(
              //   width: Screens.width(context),
              //   padding: EdgeInsets.only(
              //     left: Screens.width(context) * 0.02,
              //     right: Screens.width(context) * 0.02,
              //   ),
              //   // color: Colors.amber,
              //   child: Row(
              //     mainAxisAlignment: MainAxisAlignment.end,
              //     children: [
              //       // Container(
              //       //   decoration: BoxDecoration(
              //       //       border: Border(
              //       //           bottom: BorderSide(color: theme.primaryColor))),
              //       //   child: Text(
              //       //     "Recommadations",
              //       //     style: theme.textTheme.bodyMedium!.copyWith(
              //       //         fontSize: 16,
              //       //         color: theme.primaryColor,
              //       //         fontWeight: FontWeight.normal),
              //       //   ),
              //       // ),
              //       Container(
              //         decoration: BoxDecoration(
              //             // border: Border(
              //             //   bottom: BorderSide(
              //             //     color: theme.primaryColor
              //             //   )
              //             // )
              //             ),
              //         child: InkWell(
              //           onTap: () {
              //             Get.offAllNamed(ConstantRoutes.newvehicleinregmain);
              //             // Get.toNamed(ConstantRoutes.newscreen);
              //             //  context
              //             //               .read<JcoBintoBinController>()
              //             //               . clearpopup();
              //             //    context
              //             //               .read<JcoBintoBinController>()
              //             //               .showscanpopup(
              //             //                   context,
              //             //                   );
              //           },
              //           child: Icon(
              //             Icons.add,
              //             color: theme.primaryColor,
              //           ),
              //         ),
              //       ),
              //     ],
              //   ),
              // ),
              SizedBox(
                height: Screens.padingHeight(context) * 0.005,
              ),
              Expanded(
                child: context.watch<Vehicleinregcontroller>().isloading ==
                            false &&
                        context
                            .read<Vehicleinregcontroller>()
                            .exception!
                            .isEmpty &&
                        context
                            .read<Vehicleinregcontroller>()
                            .VehicleInReg
                            .isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              child: Image.asset('Asset/no-data.png',
                                  //               opacity: AnimationController(
                                  //     vsync: this,
                                  //     value: 1
                                  // ),.
                                  // color:Colors.transparent,
                                  // animate: true,
                                  // repeat: true,
              
                                  height: Screens.padingHeight(context) * 0.2,
                                  width: Screens.width(context) * 0.4),
                            ),
                            Text("No Data..!!"),
                          ],
                        ),
                      )
                    : context.watch<Vehicleinregcontroller>().isloading == true &&
                            context
                                .read<Vehicleinregcontroller>()
                                .exception!
                                .isEmpty &&
                            context
                                .read<Vehicleinregcontroller>()
                                .VehicleInReg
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
                        : context.watch<Vehicleinregcontroller>().isloading ==
                                    false &&
                                context
                                    .read<Vehicleinregcontroller>()
                                    .exception!
                                    .isEmpty &&
                                context
                                    .read<Vehicleinregcontroller>()
                                    .VehicleInReg
                                    .isNotEmpty
                            ? ListView.builder(
                                itemCount: context
                                    .read<Vehicleinregcontroller>()
                                    .VehicleInReg
                                    .length,
                                itemBuilder: (context, ind) {
                                  return Container(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: Screens.width(context) * 0.02,
                                        vertical: Screens.padingHeight(context) *
                                            0.001
                                            ),
                                    child: Card(
                                      elevation: 2,
                                      
                                      shape: RoundedRectangleBorder(
                                        
                                          borderRadius: BorderRadius.circular(8)),
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: context.read<Vehicleinregcontroller>().VehicleInReg[ind].Status==1?Colors.green.withOpacity(0.15):Colors.red.withOpacity(0.15),
                                           borderRadius: BorderRadius.circular(8)
                                        ),
                                        padding: EdgeInsets.symmetric(
                                            horizontal:
                                                Screens.width(context) * 0.02,
                                            vertical:
                                                Screens.padingHeight(context) *
                                                    0.01),
              
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceBetween,
                                              children: [
                                                Container(
                                                  width: Screens.width(context)*0.4,
                                                        child: Text(
                                                          "VehicleNo",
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
                                                        
                                                        alignment: Alignment.centerRight,
                                                  width: Screens.width(context)*0.4,
                                                        child: Text(
                                                          "Purpose",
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
              
                                                //        Container(
              
                                                //         width: Screens.width(context)*0.25,
                                                //         padding: EdgeInsets.all(20),
                                                //         decoration: BoxDecoration(
                                                //           color: Colors.amber.shade100,
              
                                                //           shape: BoxShape.circle,
                                                //           image: DecorationImage(
                                                //             image: NetworkImage(context.read<Vehicleinregcontroller>().VehicleInReg[ind].VehicleImgUrl.toString())
                                                //  , fit: BoxFit.fill
                                                //             )
                                                //         ),
                                                //         child: Icon(Icons.person),
                                                //   ),
                                                // Container(
                                                //   width: Screens.width(context) *
                                                //       0.6,
                                                //   // color: Colors.amber,
                                                //   child: Column(
                                                //     crossAxisAlignment:
                                                //         CrossAxisAlignment.start,
                                                //     children: [
                                                //       Container(
                                                //         child: Text(
                                                //           "VehicleNo",
                                                //           style: theme.textTheme
                                                //               .bodyMedium!
                                                //               .copyWith(
                                                //                   fontWeight:
                                                //                       FontWeight
                                                //                           .w500,
                                                //                   fontSize: 11,
                                                //                   color: Colors
                                                //                       .grey),
                                                //         ),
                                                //       ),
                                                //       SizedBox(
                                                //         height:
                                                //             Screens.padingHeight(
                                                //                     context) *
                                                //                 0.002,
                                                //       ),
                                                //       Container(
                                                //         child: Text(
                                                //           "${context.read<Vehicleinregcontroller>().VehicleInReg[ind].VehicleNo}",
                                                //           style: theme.textTheme
                                                //               .bodyMedium!
                                                //               .copyWith(
                                                //                   fontWeight:
                                                //                       FontWeight
                                                //                           .w600,
                                                //                   fontSize: 13),
                                                //         ),
                                                //       ),
                                                //       SizedBox(
                                                //         height:
                                                //             Screens.padingHeight(
                                                //                     context) *
                                                //                 0.005,
                                                //       ),
                                                //       Container(
                                                //         child: Text(
                                                //           "Purpose",
                                                //           style: theme.textTheme
                                                //               .bodyMedium!
                                                //               .copyWith(
                                                //                   fontWeight:
                                                //                       FontWeight
                                                //                           .w500,
                                                //                   fontSize: 11,
                                                //                   color: Colors
                                                //                       .grey),
                                                //         ),
                                                //       ),
                                                //       SizedBox(
                                                //         height:
                                                //             Screens.padingHeight(
                                                //                     context) *
                                                //                 0.002,
                                                //       ),
                                                //       Container(
                                                //         child: Text(
                                                //           "${context.read<Vehicleinregcontroller>().VehicleInReg[ind].Purpose == 1 ? "Purchase" : context.read<Vehicleinregcontroller>().VehicleInReg[ind].Purpose == 2 ? 'Transfer' : context.read<Vehicleinregcontroller>().VehicleInReg[ind].Purpose == 3 ? "Sales Return" : context.read<Vehicleinregcontroller>().VehicleInReg[ind].Purpose == 4 ? "Empty for Delivery" : ""}",
                                                //           style: theme.textTheme
                                                //               .bodyMedium!
                                                //               .copyWith(
                                                //                   fontWeight:
                                                //                       FontWeight
                                                //                           .w600,
                                                //                   fontSize: 13),
                                                //         ),
                                                //       ),
                                                //       SizedBox(
                                                //         height:
                                                //             Screens.padingHeight(
                                                //                     context) *
                                                //                 0.005,
                                                //       ),
                                                //       Container(
                                                //         child: Text(
                                                //           "From Party",
                                                //           style: theme.textTheme
                                                //               .bodyMedium!
                                                //               .copyWith(
                                                //                   fontWeight:
                                                //                       FontWeight
                                                //                           .w500,
                                                //                   fontSize: 11,
                                                //                   color: Colors
                                                //                       .grey),
                                                //         ),
                                                //       ),
                                                //       SizedBox(
                                                //         height:
                                                //             Screens.padingHeight(
                                                //                     context) *
                                                //                 0.002,
                                                //       ),
                                                //       Container(
                                                //         child: Text(
                                                //           "${context.read<Vehicleinregcontroller>().VehicleInReg[ind].FromParty}",
                                                //           style: theme.textTheme
                                                //               .bodyMedium!
                                                //               .copyWith(
                                                //                   fontWeight:
                                                //                       FontWeight
                                                //                           .w600,
                                                //                   fontSize: 13),
                                                //         ),
                                                //       ),
                                                //       SizedBox(
                                                //         height:
                                                //             Screens.padingHeight(
                                                //                     context) *
                                                //                 0.005,
                                                //       ),
                                                //       Container(
                                                //         child: Text(
                                                //           "Doc Reference",
                                                //           style: theme.textTheme
                                                //               .bodyMedium!
                                                //               .copyWith(
                                                //                   fontWeight:
                                                //                       FontWeight
                                                //                           .w500,
                                                //                   fontSize: 11,
                                                //                   color: Colors
                                                //                       .grey),
                                                //         ),
                                                //       ),
                                                //       SizedBox(
                                                //         height:
                                                //             Screens.padingHeight(
                                                //                     context) *
                                                //                 0.002,
                                                //       ),
                                                //       Container(
                                                //         child: Text(
                                                //           "${context.read<Vehicleinregcontroller>().VehicleInReg[ind].DocRef}",
                                                //           style: theme.textTheme
                                                //               .bodyMedium!
                                                //               .copyWith(
                                                //                   fontWeight:
                                                //                       FontWeight
                                                //                           .w600,
                                                //                   fontSize: 13),
                                                //         ),
                                                //       ),
                                                //       SizedBox(
                                                //         height:
                                                //             Screens.padingHeight(
                                                //                     context) *
                                                //                 0.005,
                                                //       ),
                                                //       Container(
                                                //         child: Text(
                                                //           "Remarks",
                                                //           style: theme.textTheme
                                                //               .bodyMedium!
                                                //               .copyWith(
                                                //                   fontWeight:
                                                //                       FontWeight
                                                //                           .w500,
                                                //                   fontSize: 11,
                                                //                   color: Colors
                                                //                       .grey),
                                                //         ),
                                                //       ),
                                                //       SizedBox(
                                                //         height:
                                                //             Screens.padingHeight(
                                                //                     context) *
                                                //                 0.002,
                                                //       ),
                                                //       Container(
                                                //         child: Text(
                                                //           "${context.read<Vehicleinregcontroller>().VehicleInReg[ind].Remarks}",
                                                //           style: theme.textTheme
                                                //               .bodyMedium!
                                                //               .copyWith(
                                                //                   fontWeight:
                                                //                       FontWeight
                                                //                           .w600,
                                                //                   fontSize: 13),
                                                //         ),
                                                //       ),
                                                //     ],
                                                //   ),
                                                // )
                                             
                                              ],
                                            ),
                                            SizedBox(
                                              height: Screens.padingHeight(context)*0.003,
                                            ),
                                                      Row(
                                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                        children: [
                                                            Container(
                                                              width: Screens.width(context)*0.4,
                                                        child: Text(
                                                          "${context.read<Vehicleinregcontroller>().VehicleInReg[ind].VehicleNo}",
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
                                                        alignment: Alignment.centerRight,
                                                          width: Screens.width(context)*0.4,
                                                        child: Text(
                                                          "${context.read<Vehicleinregcontroller>().VehicleInReg[ind].Purpose == 1 ? "Purchase" : context.read<Vehicleinregcontroller>().VehicleInReg[ind].Purpose == 2 ? 'Transfer' : context.read<Vehicleinregcontroller>().VehicleInReg[ind].Purpose == 3 ? "Sales Return" : context.read<Vehicleinregcontroller>().VehicleInReg[ind].Purpose == 4 ? "Empty for Delivery" : ""}",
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
                                                      )
                                         ,SizedBox(
                                          height: Screens.padingHeight(context)*0.005,
                                         ),
                                         Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                          context.read<Vehicleinregcontroller>().VehicleInReg[ind].Purpose == 4? Container(
                                              width: Screens.width(context)*0.4,
                                                        child: Text(
                                                          "Driver Name",
                                                          style: theme.textTheme
                                                              .bodyMedium!
                                                              .copyWith(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                  fontSize: 11,
                                                                  color: Colors
                                                                      .grey),
                                                        ),
                                                      ):  Container(
                                              width: Screens.width(context)*0.4,
                                                        child: Text(
                                                          "From Party",
                                                          style: theme.textTheme
                                                              .bodyMedium!
                                                              .copyWith(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                  fontSize: 11,
                                                                  color: Colors
                                                                      .grey),
                                                        ),
                                                      ),
                                                    context.read<Vehicleinregcontroller>().VehicleInReg[ind].Purpose == 4?      Container(
                                                          
                                                        alignment: Alignment.centerRight,
                                                            width: Screens.width(context)*0.4,
                                                        child: Text(
                                                          "Driver Phone No",
                                                          style: theme.textTheme
                                                              .bodyMedium!
                                                              .copyWith(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                  fontSize: 11,
                                                                  color: Colors
                                                                      .grey),
                                                        ),
                                                      ):    Container(
                                                          
                                                        alignment: Alignment.centerRight,
                                                            width: Screens.width(context)*0.4,
                                                        child: Text(
                                                          "Doc Reference",
                                                          style: theme.textTheme
                                                              .bodyMedium!
                                                              .copyWith(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                  fontSize: 11,
                                                                  color: Colors
                                                                      .grey),
                                                        ),
                                                      ),
              
                                          ],
                                         ),
                                         SizedBox(
                                          height: Screens.padingHeight(context)*0.002,
                                         ),
                                         Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            context.read<Vehicleinregcontroller>().VehicleInReg[ind].Purpose == 4?  Container(
                                                width: Screens.width(context)*0.4,
                                                        child: Text(
                                                          "${context.read<Vehicleinregcontroller>().VehicleInReg[ind].DriverName}",
                                                          style: theme.textTheme
                                                              .bodyMedium!
                                                              .copyWith(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontSize: 14),
                                                        ),
                                                      ):   Container(
                                                width: Screens.width(context)*0.4,
                                                        child: Text(
                                                          "${context.read<Vehicleinregcontroller>().VehicleInReg[ind].FromParty}",
                                                          style: theme.textTheme
                                                              .bodyMedium!
                                                              .copyWith(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontSize: 14),
                                                        ),
                                                      ),
                                                context.read<Vehicleinregcontroller>().VehicleInReg[ind].Purpose == 4?       Container(
                                                        
                                                        alignment: Alignment.centerRight,
                                                width: Screens.width(context)*0.4,
                                                        child: Text(
                                                          "${context.read<Vehicleinregcontroller>().VehicleInReg[ind].DriverMobile}",
                                                          style: theme.textTheme
                                                              .bodyMedium!
                                                              .copyWith(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontSize: 14),
                                                        ),
                                                      ):       Container(
                                                        
                                                        alignment: Alignment.centerRight,
                                                width: Screens.width(context)*0.4,
                                                        child: Text(
                                                          "${context.read<Vehicleinregcontroller>().VehicleInReg[ind].DocRef}",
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
                                         )
                                         
                                         
                                         ,
                                         SizedBox(
                                          height: Screens.padingHeight(context)*0.01,
                                         ),
                                         Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                           children: [
                                             Container(
                                              child: Text("Last Updated at ${Config().alignmeetingnew(context.read<Vehicleinregcontroller>().VehicleInReg[ind].UpdatedDateTime.toString())}",
                                              style: theme.textTheme.bodyMedium!.copyWith(
                                                fontSize: 11,
                                                fontWeight: FontWeight.w600,
                                                color: Colors.grey
                                              ),
                                              ),
                                             ),
                                             Container(
                                              child: InkWell(
                                                onTap: (){
                                                  setState(() {
                                                  context.read<Vehicleinregcontroller>().mavevaluestoedit(ind);
                                                  });
                                                },
                                                
                                                child: Icon(Icons.edit,color: Colors.blue,size: 20,)),
                                             ),
                                           ],
                                         ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              )
                            : Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    context
                                                .watch<Vehicleinregcontroller>()
                                                .lottie!
                                                .isNotEmpty &&
                                            context
                                                .watch<Vehicleinregcontroller>()
                                                .lottie!
                                                .contains(".png")
                                        ? InkWell(
                                            onTap: () {
                                              // HelperFunctions.clearCheckedOnBoardSharedPref();
                                              // HelperFunctions.clearUserLoggedInSharedPref();
                                            },
                                            child: Image.asset(
                                                '${context.watch<Vehicleinregcontroller>().lottie}',
                                                //               opacity: AnimationController(
                                                //     vsync: this,
                                                //     value: 1
                                                // ),
                                                // color:Colors.transparent,
                                                // animate: true,
                                                // repeat: true,
              
                                                height: Screens.padingHeight(
                                                        context) *
                                                    0.2,
                                                width:
                                                    Screens.width(context) * 0.4),
                                          )
                                        : Container(),
                                    Text(
                                        "${context.read<Vehicleinregcontroller>().exception}"),
                                  ],
                                ),
                              ),
              ),
                        ],
                      ),
            )),
      ),
    );
  }
}
