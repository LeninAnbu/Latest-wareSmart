import 'dart:developer';
import 'dart:io';

import 'package:WareSmart/constant/Screen.dart';
import 'package:WareSmart/constant/constantRoutes.dart';
import 'package:WareSmart/constant/constantvalues.dart';
import 'package:WareSmart/controller/JconBintoBinController.dart/JcoBintoBinController.dart';
import 'package:WareSmart/widgets/mobilescanner.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

class JBintoBin extends StatefulWidget {
  const JBintoBin({super.key});

  @override
  State<JBintoBin> createState() => _JBintoBinState();
}

class _JBintoBinState extends State<JBintoBin> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<JcoBintoBinController>().clearpopup(context);
    });
  }
DateTime? currentBackPressTime;
  Future<bool> onbackpress() {
    DateTime now = DateTime.now();

    if (currentBackPressTime == null ||
        now.difference(currentBackPressTime!) > Duration(seconds: 2)) {
      currentBackPressTime = now;
      print("object");
      Get.offAllNamed(ConstantRoutes.Jbintobininitial);
      return Future.value(true);
    } else {
      return Future.value(true);
    }
  }
  @override
  Widget build(BuildContext context) {
     final finaldbdata =
        context.watch<JcoBintoBinController>().serialdetaillist.reversed.toList();
    final theme = Theme.of(context);
    return WillPopScope(
       onWillPop: onbackpress,
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          centerTitle: true,
          title: Text("Bin Assign"),
          automaticallyImplyLeading: false,
      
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
            child: Container(
              height: Screens.bodyheight(context),
              width: Screens.width(context),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(
                      height: Screens.padingHeight(context) * 0.02,
                    ),
                    Container(
                      child: context.watch<JcoBintoBinController>().serialloading == true
                          ? Container(
                              height: Screens.padingHeight(context) * 0.2,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                // mainAxisSize: MainAxisSize.min,
                                children: [
                                  SpinKitThreeBounce(
                                    size: Screens.width(context) * 0.1,
                                    color: theme.primaryColor,
                                  ),
                                ],
                              ),
                            )
                          : Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SizedBox(
                                  height: Screens.padingHeight(context) * 0.01,
                                ),
                                Container(
                                  padding: EdgeInsets.only(
                                    left: Screens.width(context) * 0.02,
                                    right: Screens.width(context) * 0.02,
                                  ),
                                  // height: Screens.padingHeight(context)*0.6,
                                  width: Screens.width(context),
                                  //  constraints: BoxConstraints(
                                  //               maxHeight:
                                  //                   Screens.padingHeight(context) * 0.6,
                                  //             ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      // SizedBox(
                                      //   height: Screens.padingHeight(context) * 0.06,
                
                                      //   child: TextFormField(
                                      //     controller: context
                                      //         .read<JcoBintoBinController>()
                                      //         .mycontroller[0],
                                      //     onEditingComplete: () {
                                      //       setState(() {
                                      //         context
                                      //                 .read<JcoBintoBinController>()
                                      //                 .frombincode =
                                      //             context
                                      //                 .read<JcoBintoBinController>()
                                      //                 .mycontroller[0]
                                      //                 .text;
                                      //         context
                                      //             .read<JcoBintoBinController>()
                                      //             .afterBinScanned(
                                      //                 context
                                      //                     .read<JcoBintoBinController>()
                                      //                     .frombincode,
                                      //                 context);
                                      //       });
                                      //     },
                                      //     focusNode:
                                      //         context.read<JcoBintoBinController>().focus1,
                                      //     decoration: InputDecoration(
                                      //       labelText: "From Bin..!!",
                                      //       filled: true,
                                      //       fillColor: Colors.grey[200],
                                      //       enabledBorder: OutlineInputBorder(
                                      //         borderRadius: BorderRadius.circular(8),
                                      //         borderSide:
                                      //             BorderSide(color: theme.primaryColor),
                                      //       ),
                                      //       focusedBorder: OutlineInputBorder(
                                      //         borderRadius: BorderRadius.circular(8),
                                      //         borderSide: BorderSide(
                                      //             color: theme.primaryColor, width: 2.0),
                                      //       ),
                                      //       suffixIcon: ConstantValues.scanneruser == true
                                      //           ? Container(
                                      //               width: Screens.width(context) * 0.01)
                                      //           : IconButton(
                                      //               // iconSize:
                                      //               //     Screens.padingHeight(context) * 0.03,
                                      //               color: theme.primaryColor,
                                      //               onPressed:
                                      //                   QRscannerState.frombin == true
                                      //                       ? () {}
                                      //                       : () {
                                      //                           setState(() {
                                      //                             QRscannerState.frombin =
                                      //                                 true;
                                      //                           });
                
                                      //                           Navigator.push(
                                      //                               context,
                                      //                               MaterialPageRoute(
                                      //                                   builder: (context) =>
                                      //                                       QRscanner())).then(
                                      //                               (value) {
                                      //                             if (context
                                      //                                     .read<
                                      //                                         JcoBintoBinController>()
                                      //                                     .frombincode !=
                                      //                                 '') {
                                      //                               context
                                      //                                   .read<
                                      //                                       JcoBintoBinController>()
                                      //                                   .afterBinScanned(
                                      //                                       context
                                      //                                           .read<
                                      //                                               JcoBintoBinController>()
                                      //                                           .frombincode,
                                      //                                       context);
                                      //                             }
                                      //                           });
                                      //                         },
                                      //               icon: Icon(
                                      //                 Icons.qr_code_outlined,
                                      //                 size:
                                      //                     Screens.padingHeight(context) *
                                      //                         0.04,
                                      //               )),
                                      //       contentPadding: EdgeInsets.symmetric(
                                      //         vertical:
                                      //             Screens.padingHeight(context) * 0.02,
                                      //         horizontal: 5,
                                      //       ),
                                      //     ),
                                      //   ),
                                      // ),
                                      SizedBox(
                                        // width: Screens.width(context) ,
                                        height: Screens.padingHeight(context) * 0.06,
                                        // decoration: BoxDecoration(
                                        //     color: Colors.grey[200],
                                        //     borderRadius: BorderRadius.circular(8),
                                        //     border: Border.all(color: Colors.black26)),
                                        child: TextField(
                                          controller: context
                                              .read<JcoBintoBinController>()
                                              .mycontroller[2],
                                          focusNode: context
                                              .read<JcoBintoBinController>()
                                              .focus3,
                                          onEditingComplete: () {
                                            context
                                                    .read<JcoBintoBinController>()
                                                    .tobincode =
                                                context
                                                    .read<JcoBintoBinController>()
                                                    .mycontroller[2]
                                                    .text;
                                            context
                                                .read<JcoBintoBinController>()
                                                .afterToBinScanned(
                                                    context
                                                        .read<JcoBintoBinController>()
                                                        .tobincode,
                                                    context);
                                          },
                                          decoration: InputDecoration(
                                            labelText: "Assign Bin..!!",
                                            filled: true,
                                            fillColor: Colors.grey[200],
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(8),
                                              borderSide:
                                                  BorderSide(color: theme.primaryColor),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(8),
                                              borderSide: BorderSide(
                                                  color: theme.primaryColor, width: 2.0),
                                            ),
                                            suffixIcon: ConstantValues.scanneruser == true
                                                ? Container(
                                                    width: Screens.width(context) * 0.01)
                                                : IconButton(
                                                    iconSize:
                                                        Screens.padingHeight(context) *
                                                            0.04,
                                                    color: theme.primaryColor,
                                                    onPressed: QRscannerState.jcotobin ==
                                                            true
                                                        ? () {}
                                                        : () {
                                                            setState(() {
                                                              QRscannerState.jcotobin =
                                                                  true;
                                                            });
                
                                                            Navigator.push(
                                                                context,
                                                                MaterialPageRoute(
                                                                    builder: (context) =>
                                                                        QRscanner())).then(
                                                                (value) {
                                                              if (context
                                                                      .read<
                                                                          JcoBintoBinController>()
                                                                      .tobincode !=
                                                                  '') {
                                                                setState(() {
                                                                  context
                                                                      .read<
                                                                          JcoBintoBinController>()
                                                                      .afterToBinScanned(
                                                                          context
                                                                              .read<
                                                                                  JcoBintoBinController>()
                                                                              .tobincode,
                                                                          context);
                                                                });
                
                                                                // afterBinScanned(
                                                                //     frombincode, context);
                                                              }
                                                            });
                                                          },
                                                    icon: Icon(
                                                      Icons.qr_code_outlined,
                                                    )),
                                            contentPadding: EdgeInsets.symmetric(
                                              vertical:
                                                  Screens.padingHeight(context) * 0.02,
                                              horizontal: 5,
                                            ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        height: Screens.padingHeight(context) * 0.01,
                                      ),
                                      SizedBox(
                                        height: Screens.padingHeight(context) * 0.06,
                                        // decoration: BoxDecoration(
                                        //     color: Colors.grey[200],
                                        //     borderRadius: BorderRadius.circular(8),
                                        //     border: Border.all(color: Colors.black26)),
                                        child: TextField(
                                          controller: context
                                              .read<JcoBintoBinController>()
                                              .mycontroller[1],
                                          onTap: () {
                                            // if (context
                                            //     .read<JcoBintoBinController>()
                                            //     .mycontroller[0]
                                            //     .text
                                            //     .isEmpty) {
                                            //   context
                                            //       .read<JcoBintoBinController>()
                                            //       .showtoastInw(
                                            //           "Enter From Bin First..!!");
                                            //   context
                                            //       .read<JcoBintoBinController>()
                                            //       .focus2
                                            //       .unfocus();
                                            // } else if (context
                                            //     .read<JcoBintoBinController>()
                                            //     .mycontroller[0]
                                            //     .text
                                            //     .isNotEmpty) {
                                            //   context
                                            //       .read<JcoBintoBinController>()
                                            //       .afterBinScanned(
                                            //           context
                                            //               .read<JcoBintoBinController>()
                                            //               .mycontroller[0]
                                            //               .text,
                                            //           context);
                                            // }
                                          },
                                          onEditingComplete: () {
                                            setState(() {
                                              context
                                                      .read<JcoBintoBinController>()
                                                      .binbarcode =
                                                  context
                                                      .read<JcoBintoBinController>()
                                                      .mycontroller[1]
                                                      .text;
                                              context
                                                  .read<JcoBintoBinController>()
                                                  .afterserialscannednew(
                                                      context
                                                          .read<JcoBintoBinController>()
                                                          .binbarcode,
                                                      context);
                                              // afterBinScanned(frombincode, context);
                                            });
                                          },
                                          focusNode: context
                                              .read<JcoBintoBinController>()
                                              .focus2,
                                          decoration: InputDecoration(
                                            labelText: "Scan Barcode..!!",
                                            filled: true,
                                            fillColor: Colors.grey[200],
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(8),
                                              borderSide:
                                                  BorderSide(color: theme.primaryColor),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(8),
                                              borderSide: BorderSide(
                                                  color: theme.primaryColor, width: 2.0),
                                            ),
                                            suffixIcon: ConstantValues.scanneruser == true
                                                ? Container(
                                                    width: Screens.width(context) * 0.01)
                                                : IconButton(
                                                    // iconSize:
                                                    //     Screens.padingHeight(context) * 0.03,
                                                    color: theme.primaryColor,
                                                    onPressed: QRscannerState
                                                                .jcobinserial ==
                                                            true
                                                        ? () {}
                                                        : () {
                                                            // if (context
                                                            //     .read<
                                                            //         JcoBintoBinController>()
                                                            //     .mycontroller[0]
                                                            //     .text
                                                            //     .isEmpty) {
                                                            //   context
                                                            //       .read<
                                                            //           JcoBintoBinController>()
                                                            //       .showtoastInw(
                                                            //           "Enter From Bin First..!!");
                                                            //   context
                                                            //       .read<
                                                            //           JcoBintoBinController>()
                                                            //       .focus2
                                                            //       .unfocus();
                                                            // } else if (context
                                                            //     .read<
                                                            //         JcoBintoBinController>()
                                                            //     .mycontroller[0]
                                                            //     .text
                                                            //     .isNotEmpty) {
                                                            //   context
                                                            //       .read<
                                                            //           JcoBintoBinController>()
                                                            //       .afterBinScanned22(
                                                            //           context
                                                            //               .read<
                                                            //                   JcoBintoBinController>()
                                                            //               .mycontroller[0]
                                                            //               .text,
                                                            //           context);
                                                            // } else {
                                                            setState(() {
                                                              QRscannerState
                                                                  .jcobinserial = true;
                                                            });
                
                                                            Navigator.push(
                                                                context,
                                                                MaterialPageRoute(
                                                                    builder: (context) =>
                                                                        QRscanner())).then(
                                                                (value) {
                                                              if (context
                                                                      .read<
                                                                          JcoBintoBinController>()
                                                                      .binbarcode !=
                                                                  '') {
                                                                // setState(() {
                                                                //  serialloading == false;
                                                                // });
                                                                context
                                                                    .read<
                                                                        JcoBintoBinController>()
                                                                    .afterserialscannednew(
                                                                        context
                                                                            .read<
                                                                                JcoBintoBinController>()
                                                                            .binbarcode,
                                                                        context);
                
                                                                // afterBinScanned(
                                                                //     frombincode, context);
                                                              }
                                                            });
                                                            // }
                                                          },
                                                    icon: Icon(
                                                      Icons.qr_code_outlined,
                                                      size:
                                                          Screens.padingHeight(context) *
                                                              0.04,
                                                    )),
                                            contentPadding: EdgeInsets.symmetric(
                                              vertical:
                                                  Screens.padingHeight(context) * 0.02,
                                              horizontal: 5,
                                            ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        height: Screens.padingHeight(context) * 0.01,
                                      ),
                                      (context
                                                          .read<JcoBintoBinController>()
                                                          .firstserialdetaillist !=null&&context
                                                          .read<JcoBintoBinController>()
                                                          .firstserialdetaillist.isNotEmpty)&&  context
                                                          .read<JcoBintoBinController>()
                                                          .firstserialdetaillist[0].ManageBy!.toLowerCase() !='s'? Container(
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Container(
                                                      width: Screens.width(context) *
                                                          0.8,
                                                      height: Screens.padingHeight(context)*0.06,
                                                      
                                                      decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                  05),
                                                          // border: Border.all(
                                                          //     color: Colors.grey)
                                                              ),
                                                      child: TextFormField(
                                                        // autofocus: true,
                                                      focusNode: context
                                                            .read<JcoBintoBinController>()
                                                            .focus4,
                                                        keyboardType: TextInputType
                                                            .numberWithOptions(),
                                                            
                                                        controller: context
                                                            .read<JcoBintoBinController>()
                                                            .mycontroller[3],
                                                  
                                                        decoration: InputDecoration(
                                                          hintText: "Enter Quantity",
                                                          contentPadding:
                                                              EdgeInsets.symmetric(
                                                                  vertical: 10,
                                                                  horizontal: 10),
                                                                    filled: true,
                                                  fillColor: Colors.grey[200],
                                                  enabledBorder: OutlineInputBorder(
                                                    borderRadius: BorderRadius.circular(8),
                                                    borderSide:
                                                        BorderSide(color: theme.primaryColor),
                                                  ),
                                                  focusedBorder: OutlineInputBorder(
                                                    borderRadius: BorderRadius.circular(8),
                                                    borderSide: BorderSide(
                                                        color: theme.primaryColor, width: 2.0),
                                                  ),
                                                          // border: InputBorder.none,
                                                        ),
                                                        cursorColor: Colors.blue,
                                                      ),
                                          
                                                    ),
                                                    Container(
                                                      decoration: BoxDecoration(
                                                  color: theme.primaryColor,
                                                  borderRadius:
                                                      BorderRadius.circular(8)),
                                                      child: IconButton(onPressed: (){
                                                        if(context
                                                            .read<JcoBintoBinController>()
                                                            .mycontroller[3].text.isEmpty){
                                                              setState(() {
                                                                context
                                                            .read<JcoBintoBinController>()
                                                            .showdialogtoast(context, "Enter Quantity..!!");
                                                              });
                                          
                                          
                                                            }else{
                                                              setState(() {
                                                                  context
                                                            .read<JcoBintoBinController>()
                                                            . checkalreadyscanned(context
                                                            .read<JcoBintoBinController>()
                                                          .firstserialdetaillist![0],context);
                                                            context
                                                            .read<JcoBintoBinController>()
                                                            .firstserialdetaillist.clear();
                                                            context
                                                            .read<JcoBintoBinController>()
                                                            .mycontroller[1].clear();
                                                             context
                                                            .read<JcoBintoBinController>()
                                                            .mycontroller[3].clear();
                                                            context
                                                            .read<JcoBintoBinController>()
                                                            . focus2.requestFocus();
                                                              });
                                                           
                                                            }
                                                      }, 
                                                      icon:  Icon(
                                                    Icons.double_arrow,
                                                    color: Colors.white,
                                                  )),
                                                    )
                                            ],
                                          ),
                                        ):Container(),

                                      context
                                              .read<JcoBintoBinController>()
                                              .serialdetaillist
                                              .isEmpty
                                          ? Container()
                                          : Container(
                                           
                                          

                                              // color: Colors.amber,
                                              child: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  
                                                  Container(
                                                    alignment: Alignment.centerLeft,
                                                    child: Text(
                                                      "Item Details :",
                                                      style: theme.textTheme.bodyMedium!
                                                          .copyWith(
                                                              fontWeight: FontWeight.w600,
                                                              fontSize: 15,
                                                              color: theme.primaryColor),
                                                    ),
                                                  ),
                                                  Container(
                                                      constraints: BoxConstraints(
                                                maxHeight:
                                                    Screens.padingHeight(context) * 0.6,
                                              ),
                                                    child: ListView.builder(
                                                        shrinkWrap: true,
                                                        itemCount: finaldbdata
                                                            .length,
                                                        itemBuilder: (context, index) {
                                                          return Container(
                                                            width: Screens.width(context),
                                                            child: Card(
                                                              elevation: 2,
                                                              shape: RoundedRectangleBorder(
                                                                  borderRadius:
                                                                      BorderRadius.circular(
                                                                          8)),
                                                              child: Container(
                                                                padding: EdgeInsets.all(5),
                                                                decoration: BoxDecoration(
                                                                    color: theme
                                                                        .primaryColor
                                                                        .withOpacity(0.1),
                                                                    borderRadius:
                                                                        BorderRadius
                                                                            .circular(8)),
                                                                child: Column(
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  children: [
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
                                                                              0.6,
                                                                          child: Text(
                                                                            '${finaldbdata[index].ItemCode}',
                                                                            style: theme
                                                                                .textTheme
                                                                                .bodyMedium!
                                                                                .copyWith(),
                                                                          ),
                                                                        ),
                                                                        Container(
                                                                          // alignment: Alignment.centerRight,
                                                                          constraints:
                                                                              BoxConstraints(
                                                                            maxWidth: Screens
                                                                                    .width(
                                                                                        context) *
                                                                                0.3,
                                                                          ),
                                                                          padding:
                                                                              EdgeInsets
                                                                                  .all(5),
                                                        
                                                                          decoration: BoxDecoration(
                                                                              color: Colors
                                                                                  .yellow
                                                                                  .shade100,
                                                                              borderRadius:
                                                                                  BorderRadius
                                                                                      .circular(
                                                                                          8)),
                                                                          child: Text(
                                                                            "${finaldbdata[index].Bincode}",
                                                                            style: theme
                                                                                .textTheme
                                                                                .bodyMedium!
                                                                                .copyWith(
                                                                                    fontSize:
                                                                                        12,
                                                                                    fontWeight:
                                                                                        FontWeight.w600),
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
                                                                    Container(
                                                                      child: Text(
                                                                        '${finaldbdata[index].ItemName}',
                                                                        style: theme
                                                                            .textTheme
                                                                            .bodyMedium!
                                                                            .copyWith(),
                                                                      ),
                                                                    ),
                                                                    SizedBox(
                                                                      height: Screens
                                                                              .padingHeight(
                                                                                  context) *
                                                                          0.01,
                                                                    ),
                                                                    Row(
                                                                      children: [
                                                                        Container(
                                                                          padding: EdgeInsets.all(5),
                                                                          decoration: BoxDecoration(
                                                                            color: Colors.blue.shade100,
                                                                            borderRadius: BorderRadius.circular(8)
                                                                                                                                
                                                                          ),
                                                                          child: Text(
                                                                            '${finaldbdata[index].SerialBatchCode}',
                                                                            style: theme
                                                                                .textTheme
                                                                                .bodyMedium!
                                                                                .copyWith(),
                                                                          ),
                                                                        ),

SizedBox(width:8,),
                                                                             Text(
                                                                        'Qty:${finaldbdata[index].SerialBatchQty}',
                                                                        style: theme
                                                                            .textTheme
                                                                            .bodyMedium!
                                                                            .copyWith(),
                                                                      ),
                                                                      ],
                                                                    ),
                                                                    Row(
                                                                      mainAxisAlignment: MainAxisAlignment.end,
                                                                      children: [

                                                                   
                                                                        InkWell(
                                                                          onTap: (){
                                                                            setState(() {
                                                                                int originalIndex =
                                                                  context.read<JcoBintoBinController>().serialdetaillist
                                                                          .length -
                                                                      1 -
                                                                      index;
            
                
                                                                         context.read<JcoBintoBinController>().  showdialogback(context,originalIndex);
                                                                            });
                                                                          },
                                                                          child: Container(
                                                                              child: Icon(Icons.delete,color: Colors.red,)),
                                                                        ),
                                                                      ],
                                                                    )
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                          );
                                                        }),
                                                  ),
                                                ],
                                              ),
                                            ),
                
                                      // SizedBox(
                                      //   height: Screens.padingHeight(context) * 0.01,
                                      // ),
                                      // context
                                      //         .read<JcoBintoBinController>()
                                      //         .serialdetaillist
                                      //         .isEmpty
                                      //     ? Container()
                                      //     : SizedBox(
                                      //         // width: Screens.width(context) ,
                                      //         height:
                                      //             Screens.padingHeight(context) * 0.06,
                                      //         // decoration: BoxDecoration(
                                      //         //     color: Colors.grey[200],
                                      //         //     borderRadius: BorderRadius.circular(8),
                                      //         //     border: Border.all(color: Colors.black26)),
                                      //         child: TextField(
                                      //           controller: context
                                      //               .read<JcoBintoBinController>()
                                      //               .mycontroller[2],
                                      //           focusNode: context
                                      //               .read<JcoBintoBinController>()
                                      //               .focus3,
                                      //           onEditingComplete: () {
                                      //             context
                                      //                     .read<JcoBintoBinController>()
                                      //                     .tobincode =
                                      //                 context
                                      //                     .read<JcoBintoBinController>()
                                      //                     .mycontroller[2]
                                      //                     .text;
                                      //             context
                                      //                 .read<JcoBintoBinController>()
                                      //                 .afterToBinScanned(
                                      //                     context
                                      //                         .read<JcoBintoBinController>()
                                      //                         .tobincode,
                                      //                     context);
                                      //           },
                                      //           decoration: InputDecoration(
                                      //             labelText: "To Bin..!!",
                                      //             filled: true,
                                      //             fillColor: Colors.grey[200],
                                      //             enabledBorder: OutlineInputBorder(
                                      //               borderRadius:
                                      //                   BorderRadius.circular(8),
                                      //               borderSide: BorderSide(
                                      //                   color: theme.primaryColor),
                                      //             ),
                                      //             focusedBorder: OutlineInputBorder(
                                      //               borderRadius:
                                      //                   BorderRadius.circular(8),
                                      //               borderSide: BorderSide(
                                      //                   color: theme.primaryColor,
                                      //                   width: 2.0),
                                      //             ),
                                      //             suffixIcon:
                                      //                 ConstantValues.scanneruser == true
                                      //                     ? Container(
                                      //                         width: Screens.width(
                                      //                                 context) *
                                      //                             0.01)
                                      //                     : IconButton(
                                      //                         iconSize:
                                      //                             Screens.padingHeight(
                                      //                                     context) *
                                      //                                 0.04,
                                      //                         color: theme.primaryColor,
                                      //                         onPressed:
                                      //                             QRscannerState.tobin ==
                                      //                                     true
                                      //                                 ? () {}
                                      //                                 : () {
                                      //                                     setState(() {
                                      //                                       QRscannerState
                                      //                                               .tobin =
                                      //                                           true;
                                      //                                     });
                
                                      //                                     Navigator.push(
                                      //                                         context,
                                      //                                         MaterialPageRoute(
                                      //                                             builder:
                                      //                                                 (context) =>
                                      //                                                     QRscanner())).then(
                                      //                                         (value) {
                                      //                                       if (context
                                      //                                               .read<
                                      //                                                   JcoBintoBinController>()
                                      //                                               .tobincode !=
                                      //                                           '') {
                                      //                                         setState(
                                      //                                             () {
                                      //                                           context.read<JcoBintoBinController>().afterToBinScanned(
                                      //                                               context
                                      //                                                   .read<JcoBintoBinController>()
                                      //                                                   .tobincode,
                                      //                                               context);
                                      //                                         });
                
                                      //                                         // afterBinScanned(
                                      //                                         //     frombincode, context);
                                      //                                       }
                                      //                                     });
                                      //                                   },
                                      //                         icon: Icon(
                                      //                           Icons.qr_code_outlined,
                                      //                         )),
                                      //             contentPadding: EdgeInsets.symmetric(
                                      //               vertical:
                                      //                   Screens.padingHeight(context) *
                                      //                       0.02,
                                      //               horizontal: 5,
                                      //             ),
                                      //           ),
                                      //         ),
                                      //       ),
                                      // context
                                      //         .read<JcoBintoBinController>()
                                      //         .serialdetaillist
                                      //         .isEmpty
                                      //     ? Container()
                                      //     : SizedBox(
                                      //         height:
                                      //             Screens.padingHeight(context) * 0.01,
                                      //       ),
                                      // context
                                      //         .read<JcoBintoBinController>()
                                      //         .serialdetaillist
                                      //         .isEmpty
                                      //     ? Container()
                                      //     : SizedBox(
                                      //         height:
                                      //             Screens.padingHeight(context) * 0.06,
                                      //         // width: Screens.width(context) *0.9,
                                      //         // decoration: BoxDecoration(
                                      //         //     color: Colors.grey[200],
                                      //         //     borderRadius: BorderRadius.circular(8),
                                      //         //     border: Border.all(color: Colors.black26)),
                                      //         child: TextFormField(
                                      //           controller: context
                                      //               .read<JcoBintoBinController>()
                                      //               .mycontroller[3],
                                      //           readOnly: context
                                      //                       .read<JcoBintoBinController>()
                                      //                       .serialdetaillist[0]
                                      //                       .ManageBy!
                                      //                       .toLowerCase() !=
                                      //                   'b'
                                      //               ? true
                                      //               : false,
                                      //           keyboardType: TextInputType.number,
                                      //           decoration: InputDecoration(
                                      //               labelText: "Quantity",
                                      //               filled: true,
                                      //               fillColor: Colors.grey[200],
                                      //               enabledBorder: OutlineInputBorder(
                                      //                 borderRadius:
                                      //                     BorderRadius.circular(8),
                                      //                 borderSide: BorderSide(
                                      //                     color: theme.primaryColor),
                                      //               ),
                                      //               focusedBorder: OutlineInputBorder(
                                      //                 borderRadius:
                                      //                     BorderRadius.circular(8),
                                      //                 borderSide: BorderSide(
                                      //                     color: theme.primaryColor,
                                      //                     width: 2.0),
                                      //               ),
                                      //               contentPadding: EdgeInsets.symmetric(
                                      //                   vertical: Screens.padingHeight(
                                      //                           context) *
                                      //                       0.01,
                                      //                   horizontal: 5)),
                                      //         ),
                                      //       ),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  height: Screens.padingHeight(context) * 0.02,
                                ),
                                  Container(
                                  height: Screens.padingHeight(context) * 0.06,
                                  width: Screens.width(context) * 0.95,
                                  child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                          shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(8)
                                              // borderRadius: BorderRadius.only(
                                              //     bottomLeft: Radius.circular(8),
                                              //     bottomRight: Radius.circular(8))
                                              )),
                                      onPressed: context
                                                      .read<JcoBintoBinController>()
                                                      .mycontroller[2]
                                                      .text ==
                                                  '' ||
                                              context
                                                  .read<JcoBintoBinController>()
                                                  .serialdetaillist
                                                  .isEmpty
                                          ? () {
                                              if (context
                                                  .read<JcoBintoBinController>()
                                                  .mycontroller[2]
                                                  .text
                                                  .isEmpty) {
                                                setState(() {
                                                  context
                                                      .read<JcoBintoBinController>()
                                                      .showtoastInw(
                                                          "Scan Assign Bin..!!");
                                                });
                                              } else if (context
                                                  .read<JcoBintoBinController>()
                                                  .serialdetaillist
                                                  .isEmpty) {
                                                setState(() {
                                                  context
                                                      .read<JcoBintoBinController>()
                                                      .showtoastInw(
                                                          "Scan Serial Code..!!");
                                                });
                                              }
                                            }
                                          : () {
                                              setState(() {
                                                context
                                                    .read<JcoBintoBinController>()
                                                    .saveFinalneww(context);
                                              });
                                            },
                                      child: context
                                                  .watch<JcoBintoBinController>()
                                                  .finalloading ==
                                              true
                                          ? SpinKitThreeBounce(
                                              size: Screens.width(context) * 0.1,
                                              color: Colors.white,
                                            )
                                          : Text(
                                              "Save",
                                              style: theme.textTheme.bodyMedium!
                                                  .copyWith(color: Colors.white),
                                            )),
                                ),
                              ],
                            ),
                    ),
                  
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
