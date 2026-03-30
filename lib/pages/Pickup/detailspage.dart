import 'dart:developer';
import 'dart:io';
import 'package:WareSmart/constant/Screen.dart';
import 'package:WareSmart/constant/constantRoutes.dart';
import 'package:WareSmart/constant/testStyle.dart';
import 'package:WareSmart/controller/pickupcontroller/Pickupcontroller.dart';
import 'package:WareSmart/widgets/mobilescanner.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class detailspickup extends StatefulWidget {
  const detailspickup({super.key});

  @override
  State<detailspickup> createState() => _detailspickupState();
}

class _detailspickupState extends State<detailspickup> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      // context.read<PickupController>().disableKeyBoard(context);
    });
  }

  DateTime? currentBackPressTime;
  Future<bool> onbackpress() {
    DateTime now = DateTime.now();

    if (currentBackPressTime == null ||
        now.difference(currentBackPressTime!) > Duration(seconds: 2)) {
      currentBackPressTime = now;
      print("object");
      if (context.read<PickupController>().multiqrenabled == true) {
        Get.toNamed(ConstantRoutes.mulitiqrpage);
      } else {
        Get.toNamed(ConstantRoutes.pickupmain);
      }

      return Future.value(true);
    } else {
      return Future.value(true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
        resizeToAvoidBottomInset: true,
        body: InkWell(
          onTap: () {
            FocusScope.of(context).unfocus();
          },
          child: SingleChildScrollView(
            // reverse: true,
            child: Center(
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
                child: Stack(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        vertical: Screens.padingHeight(context) * 0.02,
                        horizontal: Screens.padingHeight(context) * 0.02,
                      ),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10)),
                      height: Screens.padingHeight(context),
                      width: Screens.width(context),
                      child: SingleChildScrollView(
                        child: Form(
                          key: context.read<PickupController>().formkey[0],
                          child: context
                                          .read<PickupController>()
                                          .pickupdetailslist !=
                                      null &&
                                  context
                                      .read<PickupController>()
                                      .pickupdetailslist
                                      .isNotEmpty
                              ? Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      height:
                                          Screens.padingHeight(context) * 0.02,
                                    ),
                                    Container(
                                      //  padding: EdgeInsets.only(left: 20.0),
                                      child: Row(
                                        children: [
                                          Container(
                                            //  color: Colors.red,
                                            width:
                                                Screens.width(context) * 0.35,
                                            child: Text('Pick Slip QR',
                                                style: TextStyles.headline(
                                                    context)),
                                          ),
                                          Container(
                                            //  color: Colors.green,
                                            width:
                                                Screens.width(context) * 0.05,
                                            child: Text(':',
                                                style: TextStyles.headline(
                                                    context)),
                                          ),
                                          context
                                                      .read<PickupController>()
                                                      .pickupdetailslist !=
                                                  null
                                              ? Container(
                                                  //color: Colors.blue,
                                                  width:
                                                      Screens.width(context) *
                                                          0.44,
                                                  child: Text(
                                                    '${context.read<PickupController>().pickupdetailslist[0].QRCode}',
                                                    style: GoogleFonts.poppins(
                                                        color: Colors.black,
                                                        // fontWeight: FontWeight.bold,
                                                        fontSize: Screens.width(
                                                                context) *
                                                            0.05),
                                                  ),
                                                )
                                              : Container(),
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      height:
                                          Screens.padingHeight(context) * 0.02,
                                    ),
                                    Container(
                                      // padding: EdgeInsets.only(left: 20.0),
                                      child: Row(
                                        children: [
                                          Container(
                                            //  color: Colors.red,
                                            width:
                                                Screens.width(context) * 0.35,
                                            child: Text(
                                              'Brand',
                                              style: GoogleFonts.poppins(
                                                  color: Colors.black,
                                                  // fontWeight: FontWeight.bold,
                                                  fontSize:
                                                      Screens.width(context) *
                                                          0.05),
                                            ),
                                          ),
                                          Container(
                                            //  color: Colors.green,
                                            width:
                                                Screens.width(context) * 0.05,
                                            child: Text(
                                              ':',
                                              style: GoogleFonts.poppins(
                                                  color: Colors.black,
                                                  // fontWeight: FontWeight.bold,
                                                  fontSize:
                                                      Screens.width(context) *
                                                          0.05),
                                            ),
                                          ),
                                          Container(
                                            //color: Colors.blue,
                                            width:
                                                Screens.width(context) * 0.44,
                                            child: Text(
                                              '${context.read<PickupController>().pickupdetailslist[0].Brand}',
                                              style: GoogleFonts.poppins(
                                                  color: Colors.black,
                                                  // fontWeight: FontWeight.bold,
                                                  fontSize:
                                                      Screens.width(context) *
                                                          0.05),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      height:
                                          Screens.padingHeight(context) * 0.02,
                                    ),
                                    Container(
                                      //  padding: EdgeInsets.only(left: 20.0),
                                      child: Row(
                                        children: [
                                          Container(
                                            //  color: Colors.red,
                                            width:
                                                Screens.width(context) * 0.35,
                                            child: Text(
                                              'SubCategory',
                                              style: GoogleFonts.poppins(
                                                  color: Colors.black,
                                                  // fontWeight: FontWeight.bold,
                                                  fontSize:
                                                      Screens.width(context) *
                                                          0.05),
                                            ),
                                          ),
                                          Container(
                                            //  color: Colors.green,
                                            width:
                                                Screens.width(context) * 0.05,
                                            child: Text(
                                              ':',
                                              style: GoogleFonts.poppins(
                                                  color: Colors.black,
                                                  // fontWeight: FontWeight.bold,
                                                  fontSize:
                                                      Screens.width(context) *
                                                          0.05),
                                            ),
                                          ),
                                          Container(
                                            //color: Colors.blue,
                                            width:
                                                Screens.width(context) * 0.44,
                                            child: Text(
                                              '${context.read<PickupController>().pickupdetailslist[0].SubCategory}',
                                              style: GoogleFonts.poppins(
                                                  color: Colors.black,
                                                  // fontWeight: FontWeight.bold,
                                                  fontSize:
                                                      Screens.width(context) *
                                                          0.05),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      height:
                                          Screens.padingHeight(context) * 0.02,
                                    ),
                                    Container(
                                      //padding: EdgeInsets.only(left: 20.0),
                                      child: Row(
                                        children: [
                                          Container(
                                            //  color: Colors.red,
                                            width:
                                                Screens.width(context) * 0.35,
                                            child: Text(
                                              'Item Code',
                                              style: GoogleFonts.poppins(
                                                  color: Colors.black,
                                                  // fontWeight: FontWeight.bold,
                                                  fontSize:
                                                      Screens.width(context) *
                                                          0.05),
                                            ),
                                          ),
                                          Container(
                                            //  color: Colors.green,
                                            width:
                                                Screens.width(context) * 0.05,
                                            child: Text(
                                              ':',
                                              style: GoogleFonts.poppins(
                                                  color: Colors.black,
                                                  // fontWeight: FontWeight.bold,
                                                  fontSize:
                                                      Screens.width(context) *
                                                          0.05),
                                            ),
                                          ),
                                          Container(
                                            //color: Colors.blue,
                                            width:
                                                Screens.width(context) * 0.44,
                                            child: Text(
                                              '${context.read<PickupController>().pickupdetailslist[0].ItemCode}',
                                              style: GoogleFonts.poppins(
                                                  color: Colors.black,
                                                  // fontWeight: FontWeight.bold,
                                                  fontSize:
                                                      Screens.width(context) *
                                                          0.05),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      height:
                                          Screens.padingHeight(context) * 0.02,
                                    ),
                                    Container(
                                      //  padding: EdgeInsets.only(left: 20.0),
                                      child: Row(
                                        children: [
                                          Container(
                                            //  color: Colors.red,
                                            width:
                                                Screens.width(context) * 0.35,
                                            child: Text(
                                              'Item Name',
                                              style: GoogleFonts.poppins(
                                                  color: Colors.black,
                                                  // fontWeight: FontWeight.bold,
                                                  fontSize:
                                                      Screens.width(context) *
                                                          0.05),
                                            ),
                                          ),
                                          Container(
                                            //  color: Colors.green,
                                            width:
                                                Screens.width(context) * 0.05,
                                            child: Text(
                                              ':',
                                              style: GoogleFonts.poppins(
                                                  color: Colors.black,
                                                  // fontWeight: FontWeight.bold,
                                                  fontSize:
                                                      Screens.width(context) *
                                                          0.05),
                                            ),
                                          ),
                                          Container(
                                            //color: Colors.blue,
                                            width:
                                                Screens.width(context) * 0.44,
                                            child: Text(
                                              '${context.read<PickupController>().pickupdetailslist[0].ItemName}',
                                              style: GoogleFonts.poppins(
                                                  color: Colors.black,
                                                  // fontWeight: FontWeight.bold,
                                                  fontSize:
                                                      Screens.width(context) *
                                                          0.05),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    SizedBox(
                                      height: Screens.width(context) * 0.02,
                                    ),
                                    Container(
                                      //  padding: EdgeInsets.only(left: 20.0),
                                      child: Row(
                                        children: [
                                          Container(
                                            //  color: Colors.red,
                                            width:
                                                Screens.width(context) * 0.35,
                                            child: Text(
                                              'Bin',
                                              style: GoogleFonts.poppins(
                                                  color: Colors.blue,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize:
                                                      Screens.width(context) *
                                                          0.05),
                                            ),
                                          ),
                                          Container(
                                            //  color: Colors.green,
                                            width:
                                                Screens.width(context) * 0.05,
                                            child: Text(
                                              ':',
                                              style: GoogleFonts.poppins(
                                                  color: Colors.blue,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize:
                                                      Screens.width(context) *
                                                          0.05),
                                            ),
                                          ),
                                          Container(
                                            //color: Colors.blue,
                                            width:
                                                Screens.width(context) * 0.44,
                                            child: Text(
                                              '${context.read<PickupController>().pickupdetailslist[0].BinCode.toString().toUpperCase()}',
                                              style: GoogleFonts.poppins(
                                                  color: Colors.blue,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize:
                                                      Screens.width(context) *
                                                          0.05),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      height:
                                          Screens.padingHeight(context) * 0.02,
                                    ),
                                    Container(
                                      //  padding: EdgeInsets.only(left: 20.0),
                                      child: Row(
                                        children: [
                                          Container(
                                            //  color: Colors.red,
                                            width:
                                                Screens.width(context) * 0.35,
                                            child: Text(
                                              'Serial Number',
                                              style: GoogleFonts.poppins(
                                                  color: Colors.blue,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize:
                                                      Screens.width(context) *
                                                          0.05),
                                            ),
                                          ),
                                          Container(
                                            //  color: Colors.green,
                                            // width: Screens.width(context) * 0.,
                                            child: Text(
                                              ': ',
                                              style: GoogleFonts.poppins(
                                                  color: Colors.blue,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize:
                                                      Screens.width(context) *
                                                          0.05),
                                            ),
                                          ),
                                          Container(
                                            // color: Colors.blue,
                                            width:
                                                Screens.width(context) * 0.50,
                                            child: Text(
                                              '${context.read<PickupController>().pickupdetailslist[0].Pref_BatchSerial.toString().toUpperCase()}',
                                              style: GoogleFonts.poppins(
                                                  color: Colors.blue,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize:
                                                      Screens.width(context) *
                                                          0.05),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      height:
                                          Screens.padingHeight(context) * 0.02,
                                    ),
                                    context
                                                .read<PickupController>()
                                                .pickupdetailslist[0]
                                                .ManageBy
                                                .toString() ==
                                            "S"
                                        ? SizedBox()
                                        : Container(
                                            //  padding: EdgeInsets.only(left: 20.0),
                                            child: Row(
                                              children: [
                                                Container(
                                                  //  color: Colors.red,
                                                  width:
                                                      Screens.width(context) *
                                                          0.35,
                                                  child: Text(
                                                    'Qty',
                                                    style: GoogleFonts.poppins(
                                                        color: Colors.blue,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: Screens.width(
                                                                context) *
                                                            0.05),
                                                  ),
                                                ),
                                                Container(
                                                  //  color: Colors.green,
                                                  // width: Screens.width(context) * 0.,
                                                  child: Text(
                                                    ': ',
                                                    style: GoogleFonts.poppins(
                                                        color: Colors.blue,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: Screens.width(
                                                                context) *
                                                            0.05),
                                                  ),
                                                ),
                                                Container(
                                                  // color: Colors.blue,
                                                  width:
                                                      Screens.width(context) *
                                                          0.50,
                                                  child: Text(
                                                    '${context.read<PickupController>().pickupdetailslist[0].Total_Line_Order_Qty}',
                                                    style: GoogleFonts.poppins(
                                                        color: Colors.blue,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: Screens.width(
                                                                context) *
                                                            0.05),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                    SizedBox(
                                      height:
                                          Screens.padingHeight(context) * 0.02,
                                    ),
                                    Container(
                                      width: Screens.width(context),
                                      height: 50,
                                      decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(05),
                                          border:
                                              Border.all(color: Colors.grey)),
                                      child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Container(
                                              width:
                                                  Screens.width(context) * 0.7,
                                              child: TextFormField(
                                                // autofocus: true,
                                                focusNode: context
                                                    .read<PickupController>()
                                                    .focus1,
                                                controller: context
                                                    .read<PickupController>()
                                                    .mycontroller[1],

                                                // validator: (value) {
                                                //   if (value!.isEmpty &&
                                                //     context.read<PickupController>().  pickupdetailslist[0]
                                                //               .serialnumber1 !=
                                                //           null) {
                                                //     return "Required *";
                                                //   }

                                                //   return null;
                                                // },
                                                onEditingComplete: () {
                                                  setState(() {
                                                    if (context
                                                            .read<
                                                                PickupController>()
                                                            .pickupdetailslist[
                                                                0]
                                                            .ManageBy!
                                                            .toLowerCase() ==
                                                        'b') {
                                                      context
                                                              .read<
                                                                  PickupController>()
                                                              .SerialscannedCode =
                                                          context
                                                              .read<
                                                                  PickupController>()
                                                              .mycontroller[1]
                                                              .text;
                                                      context
                                                          .read<
                                                              PickupController>()
                                                          .checkserialNumforbatch(
                                                              context);
                                                    } else {
                                                      context
                                                              .read<
                                                                  PickupController>()
                                                              .SerialscannedCode =
                                                          context
                                                              .read<
                                                                  PickupController>()
                                                              .mycontroller[1]
                                                              .text;
                                                      context
                                                          .read<
                                                              PickupController>()
                                                          .checkserialNum(
                                                              context);
                                                    }
                                                  });
                                                },
                                                decoration: InputDecoration(
                                                  hintText: "Serial code",
                                                  contentPadding:
                                                      EdgeInsets.symmetric(
                                                          vertical: 10,
                                                          horizontal: 10),
                                                  border: InputBorder.none,
                                                ),
                                                cursorColor: Colors.blue,
                                              ),
                                            ),
                                            InkWell(
                                              onTap: () {
                                                QRscannerState.outwarserial1 =
                                                    true;
                                                Navigator.push(
                                                        context,
                                                        MaterialPageRoute(
                                                            builder: (_) =>
                                                                QRscanner()))
                                                    .then((value) {
                                                  setState(() {});
                                                  if (context
                                                          .read<
                                                              PickupController>()
                                                          .SerialscannedCode !=
                                                      '') {
                                                    if (context
                                                            .read<
                                                                PickupController>()
                                                            .pickupdetailslist[
                                                                0]
                                                            .ManageBy!
                                                            .toLowerCase() ==
                                                        'b') {
                                                    context
                                                              .read<
                                                                  PickupController>()
                                                              .mycontroller[1]
                                                              .text=   context
                                                              .read<
                                                                  PickupController>()
                                                              .SerialscannedCode.toString() ;
                                                         
                                                      context
                                                          .read<
                                                              PickupController>()
                                                          .checkserialNumforbatch(
                                                              context);
                                                    } else {
                                                     context
                                                              .read<
                                                                  PickupController>()
                                                              .mycontroller[1]
                                                              .text=  context
                                                              .read<
                                                                  PickupController>()
                                                              .SerialscannedCode.toString() ;
                                                         
                                                      context
                                                          .read<
                                                              PickupController>()
                                                          .checkserialNum(
                                                              context);
                                                    }
                                                  }
                                                });
                                              },
                                              child: Container(
                                                // color: Colors.lightGreenAccent,
                                                child: Icon(
                                                  Icons.qr_code_outlined,
                                                  color: theme.primaryColor,
                                                  size: Screens.padingHeight(
                                                          context) *
                                                      0.06,
                                                ),
                                              ),
                                            )
                                          ]),
                                    ),

                                    SizedBox(
                                      height:
                                          Screens.padingHeight(context) * 0.02,
                                    ),
                                    context
                                                .read<PickupController>()
                                                .pickupdetailslist[0]
                                                .ManageBy
                                                .toString() ==
                                            "S"
                                        ? SizedBox()
                                        : Column(
                                            children: [
                                              context
                                                      .read<PickupController>()
                                                      .binList
                                                      .isEmpty
                                                  ? SizedBox()
                                                  : Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Container(
                                                          width: Screens.width(
                                                                  context) *
                                                              0.69,
                                                          height: 50,
                                                          decoration: BoxDecoration(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          05),
                                                              border: Border.all(
                                                                  color: Colors
                                                                      .grey)),
                                                          child:
                                                              DropdownButtonFormField<
                                                                  String>(
                                                            value: context
                                                                .watch<
                                                                    PickupController>()
                                                                .selectedBin,
                                                            hint: const Text(
                                                                "Select Bin Code"),
                                                            decoration:
                                                                InputDecoration(
                                                              border:
                                                                  InputBorder
                                                                      .none,
                                                              contentPadding:
                                                                  EdgeInsets.symmetric(
                                                                      vertical:
                                                                          10,
                                                                      horizontal:
                                                                          10),
                                                            ),
                                                            items: context
                                                                .read<
                                                                    PickupController>()
                                                                .binList
                                                                .map((bin) {
                                                              return DropdownMenuItem<
                                                                  String>(
                                                                value:
                                                                    bin.binCode,
                                                                child: Text(bin
                                                                    .binCode
                                                                    .toString()),
                                                              );
                                                            }).toList(),
                                                            onChanged: (value) {
                                                              setState(() {
                                                                context
                                                                    .read<
                                                                        PickupController>()
                                                                    .checkselectedBin(
                                                                        value
                                                                            .toString());
                                                              });
                                                            },
                                                          ),
                                                        ),
                                                        Column(
                                                          children: [
                                                            Text(
                                                              "In Stock:",
                                                              style: TextStyle(
                                                                color: Colors
                                                                    .black,
                                                              ),
                                                            ),
                                                            Text(
                                                              " ${context.read<PickupController>().selectedBinQty}",
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .black,
                                                                  fontSize: 22,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold),
                                                            )
                                                          ],
                                                        )
                                                      ],
                                                    ),
                                              SizedBox(
                                                height: Screens.padingHeight(
                                                        context) *
                                                    0.02,
                                              ),
                                              context
                                                          .read<
                                                              PickupController>()
                                                          .binList
                                                          .isEmpty ||
                                                      context
                                                              .read<
                                                                  PickupController>()
                                                              .selectedBin ==
                                                          null
                                                  ? SizedBox()
                                                  : Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Container(
                                                          width: Screens.width(
                                                                  context) *
                                                              0.7,
                                                          height: 50,
                                                          decoration: BoxDecoration(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          05),
                                                              border: Border.all(
                                                                  color: Colors
                                                                      .grey)),
                                                          child: TextFormField(
                                                            // autofocus: true,
                                                            keyboardType:
                                                                TextInputType
                                                                    .numberWithOptions(),
                                                            controller: context
                                                                .read<
                                                                    PickupController>()
                                                                .mycontroller[2],

                                                            decoration:
                                                                InputDecoration(
                                                              hintText:
                                                                  "Enter Quantity",
                                                              contentPadding:
                                                                  EdgeInsets.symmetric(
                                                                      vertical:
                                                                          10,
                                                                      horizontal:
                                                                          10),
                                                              border:
                                                                  InputBorder
                                                                      .none,
                                                            ),
                                                            cursorColor:
                                                                Colors.blue,
                                                          ),
                                                        ),
                                                        context
                                                                    .read<
                                                                        PickupController>()
                                                                    .binList
                                                                    .isEmpty ||
                                                                context
                                                                        .read<
                                                                            PickupController>()
                                                                        .selectedBin ==
                                                                    null
                                                            ? SizedBox()
                                                            : Center(
                                                                child: SizedBox(
                                                                    child:
                                                                        ElevatedButton(
                                                                style: ElevatedButton
                                                                    .styleFrom(
                                                                  backgroundColor:
                                                                      theme
                                                                          .primaryColor,
                                                                  shape: RoundedRectangleBorder(
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              5)),
                                                                ),
                                                                onPressed: context
                                                                            .watch<PickupController>()
                                                                            .isloadquantity ==
                                                                        true
                                                                    ? () {
                                                                        log("huuuuu");
                                                                      }
                                                                    : () {
                                                                        if (context
                                                                            .read<PickupController>()
                                                                            .mycontroller[2]
                                                                            .text
                                                                            .isEmpty) {
                                                                        } else {
                                                                          context
                                                                              .read<PickupController>()
                                                                              .updatelocalbatchList(context);
                                                                        }
                                                                      },
                                                                child: context
                                                                            .watch<
                                                                                PickupController>()
                                                                            .isloadquantity ==
                                                                        true
                                                                    ? Center(
                                                                        child:
                                                                            Row(
                                                                        children: [
                                                                          Container(
                                                                              height: Screens.padingHeight(context) * 0.04,
                                                                              width: Screens.width(context) * 0.05,
                                                                              child: CircularProgressIndicator(
                                                                                color: Colors.white,
                                                                              )),
                                                                        ],
                                                                      ))
                                                                    : Text(
                                                                        'Ok',
                                                                        style: GoogleFonts.poppins(
                                                                            color:
                                                                                Colors.white,
                                                                            fontSize: Screens.width(context) * 0.04),
                                                                      ),
                                                              ))),
                                                      ],
                                                    ),
                                            ],
                                          ),

                                    context
                                                .read<PickupController>()
                                                .pickedBinList
                                                .isEmpty ||
                                            context
                                                    .read<PickupController>()
                                                    .pickupdetailslist[0]
                                                    .ManageBy
                                                    .toString() ==
                                                "S"
                                        ? SizedBox()
                                        : SizedBox(
                                            height:
                                                Screens.padingHeight(context) *
                                                    0.01,
                                          ),
                                    context
                                                .read<PickupController>()
                                                .pickedBinList
                                                .isEmpty ||
                                            context
                                                    .read<PickupController>()
                                                    .pickupdetailslist[0]
                                                    .ManageBy
                                                    .toString() ==
                                                "S"
                                        ? SizedBox()
                                        : Container(
                                            constraints: BoxConstraints(
                                                maxHeight: Screens.padingHeight(
                                                        context) *
                                                    0.4),
                                            child: ListView.builder(
                                              shrinkWrap: true,
                                              physics:
                                                  const NeverScrollableScrollPhysics(),
                                              itemCount: context
                                                  .watch<PickupController>()
                                                  .pickedBinList
                                                  .length,
                                              itemBuilder: (context, index) {
                                                final item = context
                                                    .watch<PickupController>()
                                                    .pickedBinList[index];

                                                return Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          bottom: 8.0),
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                      color:
                                                          Colors.grey.shade100,
                                                      // borderRadius: BorderRadius.circular(12),
                                                    ),
                                                    child: Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              left: 8.0),
                                                      child: Row(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .center,
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          SizedBox(
                                                              width: Screens.width(
                                                                      context) *
                                                                  0.3,
                                                              child: Text(
                                                                  "${item.binCode.toString().toUpperCase()}")),
                                                          SizedBox(
                                                              width: Screens.width(
                                                                      context) *
                                                                  0.3,
                                                              child: Text(
                                                                  "${item.quantity}")),
                                                          IconButton(
                                                            icon: Icon(
                                                              Icons.delete,
                                                              color: Colors.red,
                                                              size: 25,
                                                            ),
                                                            onPressed: () {
                                                              context
                                                                  .read<
                                                                      PickupController>()
                                                                  .removePickedBin(
                                                                      index);
                                                            },
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                );
                                              },
                                            ),
                                          ),
                                    SizedBox(
                                      height:
                                          Screens.padingHeight(context) * 0.02,
                                    ),
                                    context
                                                .read<PickupController>()
                                                .pickupdetailslist[0]
                                                .ManageBy!
                                                .toLowerCase() ==
                                            's'
                                        ? Center(
                                            child: SizedBox(
                                              height: Screens.padingHeight(
                                                      context) *
                                                  0.07,
                                              width:
                                                  Screens.width(context) * 0.6,
                                              //color: Colors.red,
                                              // margin: const EdgeInsets.all(20),
                                              //   child: Center(
                                              child: ElevatedButton(
                                                style: ElevatedButton.styleFrom(
                                                  backgroundColor:
                                                      theme.primaryColor,
                                                  shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              5)),
                                                ),
                                                onPressed: context
                                                            .read<
                                                                PickupController>()
                                                            .SerialscannedCode!
                                                            .isEmpty ||
                                                        context
                                                            .read<
                                                                PickupController>()
                                                            .mycontroller[1]
                                                            .text
                                                            .isEmpty
                                                    ? null
                                                    : () {
                                                        context
                                                            .read<
                                                                PickupController>()
                                                            .Postfinalapi(
                                                                context
                                                                    .read<
                                                                        PickupController>()
                                                                    .pickupdetailslist[
                                                                        0]
                                                                    .QRCode,
                                                                context);
                                                      },
                                                child: context
                                                            .watch<
                                                                PickupController>()
                                                            .finalloading ==
                                                        false
                                                    ? Text(
                                                        'Allocate Quantity',
                                                        style: GoogleFonts.poppins(
                                                            color: Colors.white,
                                                            fontSize:
                                                                Screens.width(
                                                                        context) *
                                                                    0.04),
                                                      )
                                                    : SpinKitThreeBounce(
                                                        size: Screens
                                                                .padingHeight(
                                                                    context) *
                                                            0.05,
                                                        color: Colors.white,
                                                      ),
                                              ),
                                            ),
                                          )
                                        : Center(
                                            child: SizedBox(
                                              height: Screens.padingHeight(
                                                      context) *
                                                  0.07,
                                              width:
                                                  Screens.width(context) * 0.6,
                                              //color: Colors.red,
                                              // margin: const EdgeInsets.all(20),
                                              //   child: Center(
                                              child: ElevatedButton(
                                                style: ElevatedButton.styleFrom(
                                                  backgroundColor:
                                                      theme.primaryColor,
                                                  // backgroundColor: Colors.amber,
                                                  shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              5)),
                                                ),
                                                onPressed: context
                                                            .read<
                                                                PickupController>()
                                                            .checkfinalqty()< context.read<PickupController>().pickupdetailslist[0].Total_Line_Order_Qty 
                                                    ? null
                                                    : () {
                                                        context
                                                            .read<
                                                                PickupController>()
                                                            .postbtchfinalApi(
                                                                context,
                                                                context
                                                                    .read<
                                                                        PickupController>()
                                                                    .pickupdetailslist[
                                                                        0]
                                                                    .QRCode
                                                                    .toString());
                                                      },
                                                child: context
                                                            .watch<
                                                                PickupController>()
                                                            .finalloading ==
                                                        false
                                                    ? Text(
                                                        'Allocate Quantity',
                                                        style: GoogleFonts.poppins(
                                                            color: Colors.white,
                                                            fontSize:
                                                                Screens.width(
                                                                        context) *
                                                                    0.04),
                                                      )
                                                    : SpinKitThreeBounce(
                                                        size: Screens
                                                                .padingHeight(
                                                                    context) *
                                                            0.05,
                                                        color: Colors.white,
                                                      ),
                                              ),
                                            ),
                                          ),
                                    //Third
                                  ],
                                )
                              : Container(),
                        ),
                      ),
                    ),
                    Visibility(
                        visible: context.watch<PickupController>().checkserial,
                        child: Container(
                          width: Screens.width(context),
                          height: Screens.padingHeight(context),
                          color: Colors.white54,
                          child: Center(
                            child: SpinKitThreeBounce(
                              size: Screens.width(context) * 0.1,
                              color: Colors.blue,
                            ),
                          ),
                        ))
                  ],
                ),
              ),
            ),
          ),
        ));
  }
}
