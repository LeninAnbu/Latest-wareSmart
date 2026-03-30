import 'dart:developer';
import 'dart:io';

import 'package:WareSmart/constant/Screen.dart';
import 'package:WareSmart/constant/constantRoutes.dart';
import 'package:WareSmart/constant/testStyle.dart';
import 'package:WareSmart/controller/pickupcontroller/Pickupcontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

class MultiQRpage extends StatefulWidget {
  const MultiQRpage({super.key});

  @override
  State<MultiQRpage> createState() => _MultiQRpageState();
}

class _MultiQRpageState extends State<MultiQRpage> {
  @override
  void initState(){
     WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
       context.read<PickupController>().disableKeyBoard(context);
       if(context.read<PickupController>().multiqrenabled ==true){
        
   context.read<PickupController>().onbackclick(context);
       }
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
      return Future.value(true);
    } else {
      return Future.value(true);
    }
  }

  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return PopScope(
      canPop: false,
      onPopInvoked: (bool didpop) {
        if (didpop) return;
        onbackpress();
      },
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: Colors.grey[200],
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
              child: Container(
                        width: Screens.width(context),
                        height: Screens.fullHeight(context),
                        color: Colors.white,
                        padding: EdgeInsets.only(
                left: Screens.width(context) * 0.04,
                right: Screens.width(context) * 0.04,
                top: Screens.padingHeight(context) * 0.04,
                bottom: Screens.padingHeight(context) * 0.02),
                        // color: Colors.amber,
                        child: Column(
              children: [
                Container(
                  height: Screens.padingHeight(context) * 0.06,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: TextFormField(
                    // controller: context
                    //     .watch<PickupController>()
                    //     .mycontroller[6],
                    // style: TextStyles.bodytext2(context),
                    // onChanged: (v) {
                    //   setState(() {
                    //     context
                    //         .read<PickupController>()
                    //         .SearchFilterInwlist(v);
                    //   });
                    // },
                    decoration: InputDecoration(
                      hintText: 'Search Here!!..',
                      // AppLocalizations.of(context)!
                      //     .search_sales_quot,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      prefixIcon: IconButton(
                        icon: const Icon(Icons.search),
                        onPressed: () {
                          FocusScopeNode focus = FocusScope.of(context);
                          if (!focus.hasPrimaryFocus) {
                            focus.unfocus();
                          }
                        }, //
                        color: theme.primaryColor,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 15,
                        horizontal: 5,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: Screens.padingHeight(context) * 0.01,
                ),
                Container(
                  child: Text(
                    "QR Code - #${context.read<PickupController>().mycontroller[0].text}",
                    style: TextStyles.headline(context),
                  ),
                ),
                SizedBox(
                  height: Screens.padingHeight(context) * 0.01,
                ),
                Container(
                  child: Text(
                    "Total Count - ${context.read<PickupController>().multiqrlist.isEmpty ? "0" : context.read<PickupController>().multiqrlist.length.toString()}",
                    style: TextStyles.headline(context),
                  ),
                ),
               context.watch<PickupController>().secondload==true?Container(
              height: Screens.padingHeight(context)*0.5,
              child: Center(child: CircularProgressIndicator())): Expanded(
                    child: context.read<PickupController>().multiqrlist.isEmpty
                        ? Container(child: Center(child: Text("No data..!!")))
                        : ListView.builder(
                            itemCount: context
                                .read<PickupController>()
                                .multiqrlist
                                .length,
                            itemBuilder: (c, i) {
                              return Padding(
                                padding: EdgeInsets.only(
                                    top: Screens.width(context) * 0.01,
                                    bottom: Screens.width(context) * 0.01),
                                child: Card(
                                  elevation: 2,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8)),
                                  child: InkWell(
                                    onTap: (){
                                      setState(() {
                                        context
                                .read<PickupController>()
                                . secondpageclick(context,context
                                .read<PickupController>()
                                .multiqrlist[i].QRCode.toString());
                                      });
              
                                    },
                                    child: Container(
                                      width: Screens.width(context),
                                      padding: EdgeInsets.only(
                                          left: Screens.width(context) * 0.02,
                                          right: Screens.width(context) * 0.02,
                                          top: Screens.padingHeight(context) *
                                              0.02,
                                          bottom: Screens.padingHeight(context) *
                                              0.02),
                                      decoration: BoxDecoration(
                                          color: theme.primaryColor
                                              .withOpacity(0.06),
                                          // color: Colors.grey[200],
                                          // border: Border.all(
                                          //     // color:
                                          //     //     Colors.black26
                                          //         ),
                                          borderRadius: BorderRadius.circular(5)),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Container(
                                            width: Screens.width(context) * 0.6,
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Container(
                                                    width:
                                                        Screens.width(context) *
                                                            0.6,
                                                    //    color: Colors.red,
                                                    child: Text(
                                                      "Doc Num -#${context.read<PickupController>().multiqrlist[i].DocNumber}",
                                                      // "${grpDetailsFilter[i].ItemCode}",
                                                      style: TextStyles.bodytext3(
                                                          context),
                                                    )),
                                                Container(
                                                    width:
                                                        Screens.width(context) *
                                                            0.6,
                                                    //    color: Colors.red,
                                                    child: Text(
                                                      "QR Code -#${context.read<PickupController>().multiqrlist[i].QRCode}",
                                                      // "${grpDetailsFilter[i].ItemCode}",
                                                      style: TextStyles.bodytext3(
                                                          context),
                                                    )),
                                                SizedBox(
                                                  height: Screens.padingHeight(
                                                          context) *
                                                      0.005,
                                                ),
                                                Container(
                                                    width:
                                                        Screens.width(context) *
                                                            0.6,
                                                    //    color: Colors.red,
                                                    child: Text(
                                                      "${context.read<PickupController>().multiqrlist[i].ItemCode}",
                                                      // "${grpDetailsFilter[i].Dscription}",
                                                      style: TextStyles.bodytext3(
                                                          context),
                                                    )),
                                                SizedBox(
                                                  height: Screens.padingHeight(
                                                          context) *
                                                      0.005,
                                                ),
                                                Container(
                                                    width:
                                                        Screens.width(context) *
                                                            0.6,
                                                    //  color: Colors.red,
                                                    child: Text(
                                                      "${context.read<PickupController>().multiqrlist[i].ItemName}",
                                                      // ${grpDetailsFilter[i].Quantity.toStringAsFixed(0)}/${getQty[i]}",
                                                      style: TextStyles.bodytext3(
                                                          context),
                                                    )),
                                              ],
                                            ),
                                          ),
                                          Container(
                                            alignment: Alignment.center,
                                            width: Screens.width(context) * 0.2,
                                            //  color: Colors.red,
                                            child: CircleAvatar(
                                              radius:
                                                  Screens.width(context) * 0.06,
                                              backgroundColor: theme.primaryColor
                                                  .withOpacity(0.9),
                                              child: Icon(
                                                Icons.arrow_right_alt_rounded,
                                                color: Colors.white,
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ))
              ],
                        ),
                      ),
            )),
      ),
    );
  }
}
