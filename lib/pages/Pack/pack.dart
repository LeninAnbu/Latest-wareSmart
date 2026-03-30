
import 'dart:developer';
import 'dart:io';

import 'package:WareSmart/constant/Screen.dart';
import 'package:WareSmart/constant/constantRoutes.dart';
import 'package:WareSmart/constant/constantvalues.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class pack extends StatefulWidget {
  const pack({super.key});

  @override
  State<pack> createState() => _packState();
}

class _packState extends State<pack> {
  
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
    final theme=Theme.of(context);
    return WillPopScope(
        onWillPop: onbackpress,
      child: Scaffold(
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
                                    Text("User     : ${ConstantValues.Usercode} / ${ConstantValues.Whsecode}",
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
                                              shape: BoxShape.circle,
                                              color: Colors.green),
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
                                              shape: BoxShape.circle,
                                              color: Colors.red),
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
                            child: Text("pack",
                                textAlign: TextAlign.center,
                                style: theme.textTheme.bodyMedium!.copyWith(
                                    fontSize: 18,
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold)),
                          ), 
                              ],
                            ),
                          ),
                Expanded(child: Center(child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                                            
                                            child: Image.asset(
                                                'Asset/no-data.png',
                                                //               opacity: AnimationController(
                                                //     vsync: this,
                                                //     value: 1
                                                // ),.
                                                // color:Colors.transparent,
                                                // animate: true,
                                                // repeat: true,
            
                                                height:
                                                    Screens.padingHeight(context) *
                                                        0.2,
                                                width:
                                                    Screens.width(context) * 0.4),
                                          ),
                    Text("No data..!!"),
                  ],
                ))),
              ],
            ),
          ),
        ),
      ),
    );
  }
}