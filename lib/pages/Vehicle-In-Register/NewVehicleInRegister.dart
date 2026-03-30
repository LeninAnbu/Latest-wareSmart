import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:WareSmart/constant/Screen.dart';
import 'package:WareSmart/constant/constantRoutes.dart';
import 'package:WareSmart/controller/VehicleInRegController/NewVehicleInRegController.dart';
import 'package:WareSmart/pages/Vehicle-In-Register/dialogpage.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:open_file/open_file.dart';
import 'package:pdfx/pdfx.dart';
import 'package:provider/provider.dart';
import 'package:swipe_image_gallery/swipe_image_gallery.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class Newvehicleinregister extends StatefulWidget {
  const Newvehicleinregister({super.key});

  @override
  State<Newvehicleinregister> createState() => NewvehicleinregisterState();
}

class NewvehicleinregisterState extends State<Newvehicleinregister> {
  static bool iscomefrommain = false;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      setState(() {
        if (iscomefrommain == false) {
          context.read<Newvehicleinregcontroller>().init();
        } else if (iscomefrommain == true) {
          setState(() {
            context.read<Newvehicleinregcontroller>().checkcomefrom(setState);
            iscomefrommain = false;
          });
        }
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
      context.read<Newvehicleinregcontroller>().showdialogback(context);
      return Future.value(false);
    } else {
      return Future.value(true);
    }
  }

  StreamController<Widget> overlayController =
      StreamController<Widget>.broadcast();
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return WillPopScope(
      onWillPop: onbackpress,
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          centerTitle: true,
          leading: InkWell(onTap: onbackpress, child: Icon(Icons.arrow_back)),
          title: Text("Vehicle-In Register"),
          automaticallyImplyLeading: false,
        ),
        body: InkWell(
          onTap: () {
            setState(() {
              FocusScope.of(context).unfocus();
            });
          },
          child: SafeArea(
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
                height: Screens.fullHeight(context),
                width: Screens.width(context),
                // color: Colors.amber,
                padding: EdgeInsets.symmetric(
                    horizontal: Screens.width(context) * 0.03,
                    vertical: Screens.padingHeight(context) * 0.01),
                child: SingleChildScrollView(
                  padding: MediaQuery.of(context).viewInsets,
                  child: context
                              .watch<Newvehicleinregcontroller>()
                              .initialloading ==
                          true
                      ? Center(
                          child: SpinKitThreeBounce(
                            size: Screens.width(context) * 0.1,
                            color: Colors.white,
                          ),
                        )
                      : Column(
                          children: [
                            Container(
                              constraints: BoxConstraints(
                                maxHeight: Screens.padingHeight(context) * 0.75,
                              ),
                              child: SingleChildScrollView(
                                padding: MediaQuery.of(context).viewInsets,
                                child: Form(
                                  key: context
                                      .read<Newvehicleinregcontroller>()
                                      .formkey[0],
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        child: Text(
                                          "Vehicle Photo : ",
                                          style: theme.textTheme.bodyMedium!
                                              .copyWith(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.bold,
                                                  color: theme.primaryColor),
                                        ),
                                      ),
                                      SizedBox(
                                        height:
                                            Screens.padingHeight(context) * 0.005,
                                      ),
                                      Container(
                                        child: DottedBorder(
                                          borderType: BorderType.RRect,
                                          radius: Radius.circular(7),
                                          dashPattern: [5, 8],
                                          color:
                                              theme.primaryColor.withOpacity(0.3),
                                          padding: EdgeInsets.all(1),
                                          strokeWidth: 1,
                                          child: Container(
                                            width: Screens.width(context),
                                            alignment: Alignment.center,
                                            padding: EdgeInsets.symmetric(
                                                vertical: Screens.padingHeight(
                                                        context) *
                                                    0.01,
                                                horizontal:
                                                    Screens.width(context) *
                                                        0.01),
                                            child: Column(
                                              children: [
                                                InkWell(
                                                    onTap: () {
                                                      setState(() {
                                                        context
                                                            .read<
                                                                Newvehicleinregcontroller>()
                                                            .imagetoBinary2(
                                                                setState);
                                                      });
                                                    },
                                                    child: Icon(
                                                      Icons.add_a_photo,
                                                      color: theme.primaryColor,
                                                    )),
                                                context
                                                        .read<
                                                            Newvehicleinregcontroller>()
                                                        .filedata22
                                                        .isEmpty
                                                    ? Container()
                                                    : SizedBox(
                                                        height:
                                                            Screens.padingHeight(
                                                                    context) *
                                                                0.01,
                                                      ),
                                                context
                                                        .read<
                                                            Newvehicleinregcontroller>()
                                                        .filedata22
                                                        .isEmpty
                                                    ? Container()
                                                    : Container(
                                                        constraints: BoxConstraints(
                                                            maxHeight: Screens
                                                                    .padingHeight(
                                                                        context) *
                                                                0.3),
                                                        child: ListView.builder(
                                                            itemCount: context
                                                                .read<
                                                                    Newvehicleinregcontroller>()
                                                                .filedata22
                                                                .length,
                                                            shrinkWrap: true,
                                                            itemBuilder:
                                                                (context, ind) {
                                                              return Container(
                                                                padding: EdgeInsets
                                                                    .symmetric(
                                                                        vertical:
                                                                            Screens.padingHeight(context) *
                                                                                0.003),
                                                                child: Container(
                                                                  decoration: BoxDecoration(
                                                                      borderRadius:
                                                                          BorderRadius
                                                                              .circular(
                                                                                  5),
                                                                      color: Colors
                                                                          .green
                                                                          .withOpacity(
                                                                              0.1)),
                                                                  padding: EdgeInsets.symmetric(
                                                                      horizontal:
                                                                          Screens.width(context) *
                                                                              0.01,
                                                                      vertical: Screens.padingHeight(
                                                                              context) *
                                                                          0.005),
                                                                  child: Column(
                                                                    children: [
                                                                      Row(
                                                                        mainAxisAlignment:
                                                                            MainAxisAlignment
                                                                                .spaceBetween,
                                                                        children: [
                                                                          Container(
                                                                            decoration: BoxDecoration(
                                                                                borderRadius: BorderRadius.circular(5),
                                                                                border: Border.all(
                                                                                  color: theme.primaryColor,
                                                                                )),
                                                                            width:
                                                                                Screens.width(context) * 0.15,
                                                                            height:
                                                                                Screens.padingHeight(context) * 0.04,
                                                                            child: context.read<Newvehicleinregcontroller>().filedata22.isEmpty
                                                                                ? Container()
                                                                                : InkWell(
                                                                                    onTap: () {
                                                                                      List<Image> images = context
                                                                                          .read<Newvehicleinregcontroller>()
                                                                                          .filedata22
                                                                                          .map((e) => Image.memory(
                                                                                                context.read<Newvehicleinregcontroller>().delnotgoodimageshow1(e.fileBytes),
                                                                                                fit: BoxFit.contain,
                                                                                              ))
                                                                                          .toList();
                                                                                      SwipeImageGallery(
                                                                                        context: context,
                                                                                        children: images,
                                                                                        onSwipe: (index) {
                                                                                          print("Swiped to $index");
                                                                                        },
                                                                                        overlayController: overlayController,
                                                                                      ).show();
                                                                                    },
                                                                                    child: Image.memory(
                                                                                      context.watch<Newvehicleinregcontroller>().delnotgoodimageshow1(context.read<Newvehicleinregcontroller>().filedata22[0].fileBytes),
                                                                                      fit: BoxFit.fill,
                                                                                    ),
                                                                                  ),
                                                                          ),
                                                                          Container(
                                                                            child:
                                                                                Text(
                                                                              "Vehicle Image ${context.read<Newvehicleinregcontroller>().filedata22.isEmpty ? "" : context.read<Newvehicleinregcontroller>().filedata22[0].fileName.split(".").last}",
                                                                              style:
                                                                                  theme.textTheme.bodyMedium!.copyWith(fontSize: 13, fontWeight: FontWeight.w600),
                                                                            ),
                                                                          ),
                                                                          Container(
                                                                            child: InkWell(
                                                                                onTap: () {
                                                                                  setState(() {
                                                                                    context.read<Newvehicleinregcontroller>().filedata22.removeAt(ind);
                                                                                  });
                                                                                },
                                                                                child: Icon(
                                                                                  Icons.delete,
                                                                                  color: Colors.red,
                                                                                )),
                                                                          ),
                                                                        ],
                                                                      )
                                                                    ],
                                                                  ),
                                                                ),
                                                              );
                                                            }),
                                                      ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                      Container(
                                        child: Text(
                                          "Vehicle No : ",
                                          style: theme.textTheme.bodyMedium!
                                              .copyWith(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.bold,
                                                  color: theme.primaryColor),
                                        ),
                                      ),
                                      SizedBox(
                                        height:
                                            Screens.padingHeight(context) * 0.005,
                                      ),
                                      Container(
                                        child: TextFormField(
                                          controller: context
                                              .read<Newvehicleinregcontroller>()
                                              .mycontroller[0],
                                          onEditingComplete: () {},
                                          validator: (v) {
                                            if (v!.isEmpty) {
                                              return "*Required Vehicle No ";
                                            }
                                            return null;
                                          },
                                          decoration: InputDecoration(
                                            hintStyle: TextStyle(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 13,
                                            ),
                                            hintText: "Vehicle No",
                                            filled: true,
                                            fillColor: Colors.grey[200],
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              borderSide: BorderSide(
                                                  color: theme.primaryColor),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              borderSide: BorderSide(
                                                  color: theme.primaryColor),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              borderSide: BorderSide(
                                                  color: theme.primaryColor),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              borderSide: BorderSide(
                                                  color: theme.primaryColor,
                                                  width: 2.0),
                                            ),
                                            contentPadding: EdgeInsets.symmetric(
                                              vertical:
                                                  Screens.padingHeight(context) *
                                                      0.016,
                                              horizontal: 5,
                                            ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        height:
                                            Screens.padingHeight(context) * 0.01,
                                      ),
                                      Container(
                                        child: Text(
                                          "Purpose : ",
                                          style: theme.textTheme.bodyMedium!
                                              .copyWith(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.bold,
                                                  color: theme.primaryColor),
                                        ),
                                      ),
                                      Wrap(
                                          spacing: 0.0,
                                          runSpacing: 0.0,
                                          children:
                                              listContainercivilloft(theme)),
                                      SizedBox(
                                        height:
                                            Screens.padingHeight(context) * 0.01,
                                      ),
                                      Container(
                                        child: Text(
                                          "Attachment : ",
                                          style: theme.textTheme.bodyMedium!
                                              .copyWith(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.bold,
                                                  color: theme.primaryColor),
                                        ),
                                      ),
                                      SizedBox(
                                        height:
                                            Screens.padingHeight(context) * 0.005,
                                      ),
                                      Container(
                                        child: DottedBorder(
                                          borderType: BorderType.RRect,
                                          radius: Radius.circular(7),
                                          dashPattern: [5, 8],
                                          color:
                                              theme.primaryColor.withOpacity(0.3),
                                          padding: EdgeInsets.all(1),
                                          strokeWidth: 1,
                                          child: Container(
                                            width: Screens.width(context),
                                            alignment: Alignment.center,
                                            padding: EdgeInsets.symmetric(
                                                vertical: Screens.padingHeight(
                                                        context) *
                                                    0.01,
                                                horizontal:
                                                    Screens.width(context) *
                                                        0.01),
                                            child: Column(
                                              children: [
                                                InkWell(
                                                    onTap: () {
                                                      setState(() {
                                                        showModalBottomSheet(
                                                            context: context,
                                                            shape:
                                                                RoundedRectangleBorder(
                                                                    borderRadius:
                                                                        BorderRadius
                                                                            .only(
                                                              topLeft:
                                                                  Radius.circular(
                                                                      30),
                                                              topRight:
                                                                  Radius.circular(
                                                                      30),
                                                            )),
                                                            builder: (_) {
                                                              return dialogpage();
                                                            });
                                                      });
                                                    },
                                                    child: Icon(
                                                      Icons.add_a_photo,
                                                      color: theme.primaryColor,
                                                    )),
                                                context
                                                        .read<
                                                            Newvehicleinregcontroller>()
                                                        .filedata
                                                        .isEmpty
                                                    ? Container()
                                                    : SizedBox(
                                                        height:
                                                            Screens.padingHeight(
                                                                    context) *
                                                                0.01,
                                                      ),
                                                context
                                                        .read<
                                                            Newvehicleinregcontroller>()
                                                        .filedata
                                                        .isEmpty
                                                    ? Container()
                                                    : Container(
                                                        constraints: BoxConstraints(
                                                            maxHeight: Screens
                                                                    .padingHeight(
                                                                        context) *
                                                                0.3),
                                                        child: ListView.builder(
                                                          itemCount: context
                                                              .read<
                                                                  Newvehicleinregcontroller>()
                                                              .filedata
                                                              .length,
                                                          shrinkWrap: true,
                                                          itemBuilder:
                                                              (context, ind) {
                                                            final controller =
                                                                context.read<
                                                                    Newvehicleinregcontroller>();
                                                            final file =
                                                                controller
                                                                        .filedata[
                                                                    ind];
                                                            final ext = file
                                                                .fileName
                                                                .split(".")
                                                                .last
                                                                .toLowerCase();
              
                                                            bool isImage = [
                                                              "jpg",
                                                              "jpeg",
                                                              "png"
                                                            ].contains(ext);
                                                            bool isPDF =
                                                                ext == "pdf";
              
                                                            return Container(
                                                              padding: EdgeInsets
                                                                  .symmetric(
                                                                vertical: Screens
                                                                        .padingHeight(
                                                                            context) *
                                                                    0.003,
                                                              ),
                                                              child: Container(
                                                                decoration:
                                                                    BoxDecoration(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              5),
                                                                  color: Colors
                                                                      .green
                                                                      .withOpacity(
                                                                          0.1),
                                                                ),
                                                                padding: EdgeInsets
                                                                    .symmetric(
                                                                  horizontal:
                                                                      Screens.width(
                                                                              context) *
                                                                          0.01,
                                                                  vertical: Screens
                                                                          .padingHeight(
                                                                              context) *
                                                                      0.005,
                                                                ),
                                                                child: Row(
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .spaceBetween,
                                                                  children: [
                                                                    Container(
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        borderRadius:
                                                                            BorderRadius.circular(
                                                                                5),
                                                                        border: Border.all(
                                                                            color:
                                                                                theme.primaryColor),
                                                                      ),
                                                                      width: Screens.width(
                                                                              context) *
                                                                          0.15,
                                                                      height: Screens.padingHeight(
                                                                              context) *
                                                                          0.04,
                                                                      child:
                                                                          InkWell(
                                                                        onTap:
                                                                            () {
                                                                          final ext = file
                                                                              .fileName
                                                                              .split('.')
                                                                              .last
                                                                              .toLowerCase();
              
                                                                          if ([
                                                                            "jpg",
                                                                            "jpeg",
                                                                            "png"
                                                                          ].contains(
                                                                              ext)) {
                                                                            // Image preview
                                                                            List<Image> images = controller
                                                                                .filedata
                                                                                .where((e) {
                                                                                  final ext = e.fileName.split('.').last.toLowerCase();
                                                                                  return [
                                                                                        "jpg",
                                                                                        "jpeg",
                                                                                        "png"
                                                                                      ].contains(ext) &&
                                                                                      e.fileBytes != null;
                                                                                })
                                                                                .map((e) => Image.memory(
                                                                                      base64Decode(e.fileBytes!),
                                                                                      fit: BoxFit.contain,
                                                                                    ))
                                                                                .toList();
              
                                                                            SwipeImageGallery(
                                                                              context:
                                                                                  context,
                                                                              children:
                                                                                  images,
                                                                              overlayController:
                                                                                  overlayController,
                                                                            ).show();
                                                                          } else if (ext ==
                                                                              "pdf") {
                                                                            // PDF preview
                                                                            Navigator
                                                                                .push(
                                                                              context,
                                                                              MaterialPageRoute(
                                                                                builder: (_) => WillPopScope(
                                                                                  onWillPop: ()async{
                                                                                    Navigator.pop(context);
                                                                                    return true;
                                                                                  },
                                                                                  child: Scaffold(
                                                                                    appBar: AppBar(title: Text(file.fileName)),
                                                                                    body: PdfView(
                                                                                      controller: PdfController(
                                                                                        document: PdfDocument.openFile(file.fileName), // Use path, not base64
                                                                                      ),
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            );
                                                                          } else {
                                                                            // Open other file types externally
                                                                            OpenFile.open(
                                                                                file.fileName);
                                                                          }
                                                                        },
                                                                        child: isImage
                                                                            ? Image.memory(
                                                                                controller.delnotgoodimageshow1(
                                                                                  file.fileBytes,
                                                                                ),
                                                                                fit: BoxFit.cover,
                                                                              )
                                                                            : Center(
                                                                                child: Icon(
                                                                                  isPDF ? Icons.picture_as_pdf : Icons.insert_drive_file,
                                                                                  color: theme.primaryColor,
                                                                                ),
                                                                              ),
                                                                      ),
                                                                    ),
              
                                                                    // FILE NAME
                                                                    Expanded(
                                                                      child: Text(
                                                                        "${file.fileName.split("/").last}",
                                                                        style: theme
                                                                            .textTheme
                                                                            .bodyMedium!
                                                                            .copyWith(
                                                                          fontSize:
                                                                              13,
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                        ),
                                                                        overflow:
                                                                            TextOverflow
                                                                                .ellipsis,
                                                                      ),
                                                                    ),
              
                                                                    // DELETE
                                                                    InkWell(
                                                                      onTap: () {
                                                                        setState(
                                                                            () {
                                                                          controller
                                                                              .filedata
                                                                              .removeAt(ind);
                                                                        });
                                                                      },
                                                                      child: Icon(
                                                                          Icons
                                                                              .delete,
                                                                          color: Colors
                                                                              .red),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            );
                                                          },
                                                        ),
                                                      ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        height:
                                            Screens.padingHeight(context) * 0.01,
                                      ),
                                      context
                                                      .read<
                                                          Newvehicleinregcontroller>()
                                                      .currentcivilloft ==
                                                  null ||
                                              context
                                                      .read<
                                                          Newvehicleinregcontroller>()
                                                      .currentcivilloft ==
                                                  ''
                                          ? Container()
                                          : context
                                                      .read<
                                                          Newvehicleinregcontroller>()
                                                      .currentcivilloft ==
                                                  'Empty for Delivery'
                                              ? Container(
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
                                                              "Driver Name : ",
                                                              style: theme
                                                                  .textTheme
                                                                  .bodyMedium!
                                                                  .copyWith(
                                                                      fontSize:
                                                                          14,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold,
                                                                      color: theme
                                                                          .primaryColor),
                                                            ),
                                                          ),
                                                          SizedBox(
                                                            height: Screens
                                                                    .padingHeight(
                                                                        context) *
                                                                0.005,
                                                          ),
                                                          Container(
                                                            width: Screens.width(
                                                                    context) *
                                                                0.4,
                                                            child: Text(
                                                              "Driver Phone No : ",
                                                              style: theme
                                                                  .textTheme
                                                                  .bodyMedium!
                                                                  .copyWith(
                                                                      fontSize:
                                                                          14,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold,
                                                                      color: theme
                                                                          .primaryColor),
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
                                                                0.44,
                                                            child: TextFormField(
                                                              controller: context
                                                                  .read<
                                                                      Newvehicleinregcontroller>()
                                                                  .mycontroller[6],
                                                              validator: (v) {
                                                                if (v!.isEmpty) {
                                                                  return "*Required Driver Name ";
                                                                }
                                                                return null;
                                                              },
                                                              onEditingComplete:
                                                                  () {},
                                                              decoration:
                                                                  InputDecoration(
                                                                hintStyle:
                                                                    TextStyle(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                  fontSize: 13,
                                                                ),
                                                                hintText:
                                                                    "Driver Name",
                                                                filled: true,
                                                                fillColor: Colors
                                                                    .grey[200],
                                                                errorBorder:
                                                                    OutlineInputBorder(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              8),
                                                                  borderSide: BorderSide(
                                                                      color: theme
                                                                          .primaryColor),
                                                                ),
                                                                focusedErrorBorder:
                                                                    OutlineInputBorder(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              8),
                                                                  borderSide: BorderSide(
                                                                      color: theme
                                                                          .primaryColor),
                                                                ),
                                                                enabledBorder:
                                                                    OutlineInputBorder(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              8),
                                                                  borderSide: BorderSide(
                                                                      color: theme
                                                                          .primaryColor),
                                                                ),
                                                                focusedBorder:
                                                                    OutlineInputBorder(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              8),
                                                                  borderSide: BorderSide(
                                                                      color: theme
                                                                          .primaryColor,
                                                                      width: 2.0),
                                                                ),
                                                                isDense: true,
                                                                contentPadding:
                                                                    EdgeInsets
                                                                        .symmetric(
                                                                  vertical: Screens
                                                                          .padingHeight(
                                                                              context) *
                                                                      0.016,
                                                                  horizontal: 5,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                          Container(
                                                            width: Screens.width(
                                                                    context) *
                                                                0.44,
                                                            child: TextFormField(
                                                              controller: context
                                                                  .read<
                                                                      Newvehicleinregcontroller>()
                                                                  .mycontroller[7],
                                                              validator: (v) {
                                                                if (v!.isEmpty) {
                                                                  return "*Required Driver Phone No ";
                                                                }
                                                                return null;
                                                              },
                                                              inputFormatters: [
                                                                FilteringTextInputFormatter
                                                                    .digitsOnly,
                                                                new LengthLimitingTextInputFormatter(
                                                                    10),
                                                              ],
                                                              keyboardType:
                                                                  TextInputType
                                                                      .number,
                                                              onEditingComplete:
                                                                  () {},
                                                              decoration:
                                                                  InputDecoration(
                                                                hintStyle:
                                                                    TextStyle(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                  fontSize: 13,
                                                                ),
                                                                hintText:
                                                                    "Driver Phone No",
                                                                filled: true,
                                                                fillColor: Colors
                                                                    .grey[200],
                                                                errorBorder:
                                                                    OutlineInputBorder(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              8),
                                                                  borderSide: BorderSide(
                                                                      color: theme
                                                                          .primaryColor),
                                                                ),
                                                                focusedErrorBorder:
                                                                    OutlineInputBorder(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              8),
                                                                  borderSide: BorderSide(
                                                                      color: theme
                                                                          .primaryColor),
                                                                ),
                                                                enabledBorder:
                                                                    OutlineInputBorder(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              8),
                                                                  borderSide: BorderSide(
                                                                      color: theme
                                                                          .primaryColor),
                                                                ),
                                                                focusedBorder:
                                                                    OutlineInputBorder(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              8),
                                                                  borderSide: BorderSide(
                                                                      color: theme
                                                                          .primaryColor,
                                                                      width: 2.0),
                                                                ),
                                                                isDense: true,
                                                                contentPadding:
                                                                    EdgeInsets
                                                                        .symmetric(
                                                                  vertical: Screens
                                                                          .padingHeight(
                                                                              context) *
                                                                      0.016,
                                                                  horizontal: 5,
                                                                ),
                                                              ),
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
                                                        children: [],
                                                      ),
                                                      Container(
                                                        width: Screens.width(
                                                                context) *
                                                            0.4,
                                                        child: Text(
                                                          "KM Reading : ",
                                                          style: theme.textTheme
                                                              .bodyMedium!
                                                              .copyWith(
                                                                  fontSize: 14,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  color: theme
                                                                      .primaryColor),
                                                        ),
                                                      ),
                                                      SizedBox(
                                                        height:
                                                            Screens.padingHeight(
                                                                    context) *
                                                                0.005,
                                                      ),
                                                      Container(
                                                        // width: Screens.width(context)*0.43,
                                                        child: TextFormField(
                                                          controller: context
                                                              .read<
                                                                  Newvehicleinregcontroller>()
                                                              .mycontroller[8],
                                                          validator: (v) {
                                                            if (v!.isEmpty) {
                                                              return "*Required KM Reading ";
                                                            }
                                                            return null;
                                                          },
                                                          inputFormatters: [
                                                            FilteringTextInputFormatter
                                                                .digitsOnly,
                                                          ],
                                                          keyboardType:
                                                              TextInputType
                                                                  .number,
                                                          onEditingComplete:
                                                              () {},
                                                          decoration:
                                                              InputDecoration(
                                                            hintStyle: TextStyle(
                                                              fontWeight:
                                                                  FontWeight.w500,
                                                              fontSize: 13,
                                                            ),
                                                            hintText:
                                                                "KM Reading",
                                                            filled: true,
                                                            fillColor:
                                                                Colors.grey[200],
                                                            errorBorder:
                                                                OutlineInputBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8),
                                                              borderSide: BorderSide(
                                                                  color: theme
                                                                      .primaryColor),
                                                            ),
                                                            focusedErrorBorder:
                                                                OutlineInputBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8),
                                                              borderSide: BorderSide(
                                                                  color: theme
                                                                      .primaryColor),
                                                            ),
                                                            enabledBorder:
                                                                OutlineInputBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8),
                                                              borderSide: BorderSide(
                                                                  color: theme
                                                                      .primaryColor),
                                                            ),
                                                            focusedBorder:
                                                                OutlineInputBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8),
                                                              borderSide: BorderSide(
                                                                  color: theme
                                                                      .primaryColor,
                                                                  width: 2.0),
                                                            ),
                                                            isDense: true,
                                                            contentPadding:
                                                                EdgeInsets
                                                                    .symmetric(
                                                              vertical: Screens
                                                                      .padingHeight(
                                                                          context) *
                                                                  0.016,
                                                              horizontal: 5,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      SizedBox(
                                                        height:
                                                            Screens.padingHeight(
                                                                    context) *
                                                                0.01,
                                                      ),
                                                      Container(
                                                        width: Screens.width(
                                                                context) *
                                                            0.4,
                                                        child: Text(
                                                          "KM Reading Photo : ",
                                                          style: theme.textTheme
                                                              .bodyMedium!
                                                              .copyWith(
                                                                  fontSize: 14,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  color: theme
                                                                      .primaryColor),
                                                        ),
                                                      ),
                                                      SizedBox(
                                                        height:
                                                            Screens.padingHeight(
                                                                    context) *
                                                                0.005,
                                                      ),
                                                      Container(
                                                        child: DottedBorder(
                                                          borderType:
                                                              BorderType.RRect,
                                                          radius:
                                                              Radius.circular(7),
                                                          dashPattern: [5, 8],
                                                          color: theme
                                                              .primaryColor
                                                              .withOpacity(0.3),
                                                          padding:
                                                              EdgeInsets.all(1),
                                                          strokeWidth: 1,
                                                          child: Container(
                                                            width: Screens.width(
                                                                context),
                                                            alignment:
                                                                Alignment.center,
                                                            padding: EdgeInsets.symmetric(
                                                                vertical: Screens
                                                                        .padingHeight(
                                                                            context) *
                                                                    0.01,
                                                                horizontal:
                                                                    Screens.width(
                                                                            context) *
                                                                        0.01),
                                                            child: Column(
                                                              children: [
                                                                InkWell(
                                                                    onTap: () {
                                                                      setState(
                                                                          () {
                                                                        context
                                                                            .read<
                                                                                Newvehicleinregcontroller>()
                                                                            .imagetoBinary3(
                                                                                setState);
                                                                      });
                                                                    },
                                                                    child: Icon(
                                                                      Icons
                                                                          .add_a_photo,
                                                                      color: theme
                                                                          .primaryColor,
                                                                    )),
                                                                context
                                                                        .read<
                                                                            Newvehicleinregcontroller>()
                                                                        .filedata33
                                                                        .isEmpty
                                                                    ? Container()
                                                                    : SizedBox(
                                                                        height: Screens.padingHeight(
                                                                                context) *
                                                                            0.01,
                                                                      ),
                                                                context
                                                                        .read<
                                                                            Newvehicleinregcontroller>()
                                                                        .filedata33
                                                                        .isEmpty
                                                                    ? Container()
                                                                    : Container(
                                                                        constraints:
                                                                            BoxConstraints(
                                                                                maxHeight: Screens.padingHeight(context) * 0.3),
                                                                        child: ListView.builder(
                                                                            itemCount: context.read<Newvehicleinregcontroller>().filedata33.length,
                                                                            shrinkWrap: true,
                                                                            itemBuilder: (context, ind) {
                                                                              return Container(
                                                                                padding: EdgeInsets.symmetric(vertical: Screens.padingHeight(context) * 0.003),
                                                                                child: Container(
                                                                                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(5), color: Colors.green.withOpacity(0.1)),
                                                                                  padding: EdgeInsets.symmetric(horizontal: Screens.width(context) * 0.01, vertical: Screens.padingHeight(context) * 0.005),
                                                                                  child: Column(
                                                                                    children: [
                                                                                      Row(
                                                                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                                        children: [
                                                                                          Container(
                                                                                            decoration: BoxDecoration(
                                                                                                borderRadius: BorderRadius.circular(5),
                                                                                                border: Border.all(
                                                                                                  color: theme.primaryColor,
                                                                                                )),
                                                                                            width: Screens.width(context) * 0.15,
                                                                                            height: Screens.padingHeight(context) * 0.04,
                                                                                            child: context.read<Newvehicleinregcontroller>().filedata33.isEmpty
                                                                                                ? Container()
                                                                                                : InkWell(
                                                                                                    onTap: () {
                                                                                                      List<Image> images = context
                                                                                                          .read<Newvehicleinregcontroller>()
                                                                                                          .filedata33
                                                                                                          .map((e) => Image.memory(
                                                                                                                context.read<Newvehicleinregcontroller>().delnotgoodimageshow1(e.fileBytes),
                                                                                                                fit: BoxFit.contain,
                                                                                                              ))
                                                                                                          .toList();
                                                                                                      SwipeImageGallery(
                                                                                                        context: context,
                                                                                                        children: images,
                                                                                                        onSwipe: (index) {
                                                                                                          print("Swiped to $index");
                                                                                                        },
                                                                                                        overlayController: overlayController,
                                                                                                      ).show();
                                                                                                    },
                                                                                                    child: Image.memory(
                                                                                                      context.watch<Newvehicleinregcontroller>().delnotgoodimageshow1(context.read<Newvehicleinregcontroller>().filedata33[0].fileBytes),
                                                                                                      fit: BoxFit.fill,
                                                                                                    ),
                                                                                                  ),
                                                                                          ),
                                                                                          Container(
                                                                                            child: Text(
                                                                                              "Vehicle Image ${context.read<Newvehicleinregcontroller>().filedata33.isEmpty ? "" : context.read<Newvehicleinregcontroller>().filedata33[0].fileName.split(".").last}",
                                                                                              style: theme.textTheme.bodyMedium!.copyWith(fontSize: 13, fontWeight: FontWeight.w600),
                                                                                            ),
                                                                                          ),
                                                                                          Container(
                                                                                            child: InkWell(
                                                                                                onTap: () {
                                                                                                  setState(() {
                                                                                                    context.read<Newvehicleinregcontroller>().filedata33.removeAt(ind);
                                                                                                  });
                                                                                                },
                                                                                                child: Icon(
                                                                                                  Icons.delete,
                                                                                                  color: Colors.red,
                                                                                                )),
                                                                                          ),
                                                                                        ],
                                                                                      )
                                                                                    ],
                                                                                  ),
                                                                                ),
                                                                              );
                                                                            }),
                                                                      ),
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                      ),
              
                                                      // Row(
                                                      //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                      //   children: [
              
                                                      //   ],
                                                      // ),
              
                                                      SizedBox(
                                                        height:
                                                            Screens.padingHeight(
                                                                    context) *
                                                                0.01,
                                                      ),
                                                    ],
                                                  ),
                                                )
                                              : Container(
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment.start,
                                                    children: [
                                                      Container(
                                                        child: Text(
                                                          "From Party : ",
                                                          style: theme.textTheme
                                                              .bodyMedium!
                                                              .copyWith(
                                                                  fontSize: 14,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  color: theme
                                                                      .primaryColor),
                                                        ),
                                                      ),
                                                      SizedBox(
                                                        height:
                                                            Screens.padingHeight(
                                                                    context) *
                                                                0.005,
                                                      ),
                                                      Container(
                                                        child: TextFormField(
                                                          controller: context
                                                              .read<
                                                                  Newvehicleinregcontroller>()
                                                              .mycontroller[1],
                                                          validator: (v) {
                                                            if (v!.isEmpty) {
                                                              return "*Required From Party ";
                                                            }
                                                            return null;
                                                          },
                                                          onEditingComplete:
                                                              () {},
                                                          decoration:
                                                              InputDecoration(
                                                            hintStyle: TextStyle(
                                                              fontWeight:
                                                                  FontWeight.w500,
                                                              fontSize: 13,
                                                            ),
                                                            hintText:
                                                                "From Party",
                                                            filled: true,
                                                            fillColor:
                                                                Colors.grey[200],
                                                            errorBorder:
                                                                OutlineInputBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8),
                                                              borderSide: BorderSide(
                                                                  color: theme
                                                                      .primaryColor),
                                                            ),
                                                            focusedErrorBorder:
                                                                OutlineInputBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8),
                                                              borderSide: BorderSide(
                                                                  color: theme
                                                                      .primaryColor),
                                                            ),
                                                            enabledBorder:
                                                                OutlineInputBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8),
                                                              borderSide: BorderSide(
                                                                  color: theme
                                                                      .primaryColor),
                                                            ),
                                                            focusedBorder:
                                                                OutlineInputBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8),
                                                              borderSide: BorderSide(
                                                                  color: theme
                                                                      .primaryColor,
                                                                  width: 2.0),
                                                            ),
                                                            isDense: true,
                                                            contentPadding:
                                                                EdgeInsets
                                                                    .symmetric(
                                                              vertical: Screens
                                                                      .padingHeight(
                                                                          context) *
                                                                  0.016,
                                                              horizontal: 5,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      SizedBox(
                                                        height:
                                                            Screens.padingHeight(
                                                                    context) *
                                                                0.01,
                                                      ),
                                                      Container(
                                                        child: Text(
                                                          "Doc Reference : ",
                                                          style: theme.textTheme
                                                              .bodyMedium!
                                                              .copyWith(
                                                                  fontSize: 14,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  color: theme
                                                                      .primaryColor),
                                                        ),
                                                      ),
                                                      SizedBox(
                                                        height:
                                                            Screens.padingHeight(
                                                                    context) *
                                                                0.005,
                                                      ),
                                                      Container(
                                                        child: TextFormField(
                                                          controller: context
                                                              .read<
                                                                  Newvehicleinregcontroller>()
                                                              .mycontroller[2],
                                                          //     validator: (v){
                                                          //   if(v!.isEmpty){
                                                          //     return "*Required Doc Reference ";
              
                                                          //   }
                                                          //   return null;
                                                          // },
                                                          onEditingComplete:
                                                              () {},
              
                                                          decoration:
                                                              InputDecoration(
                                                            hintStyle: TextStyle(
                                                              fontWeight:
                                                                  FontWeight.w500,
                                                              fontSize: 13,
                                                            ),
                                                            hintText:
                                                                "Doc Reference",
                                                            filled: true,
                                                            fillColor:
                                                                Colors.grey[200],
                                                            errorBorder:
                                                                OutlineInputBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8),
                                                              borderSide: BorderSide(
                                                                  color: theme
                                                                      .primaryColor),
                                                            ),
                                                            focusedErrorBorder:
                                                                OutlineInputBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8),
                                                              borderSide: BorderSide(
                                                                  color: theme
                                                                      .primaryColor),
                                                            ),
                                                            enabledBorder:
                                                                OutlineInputBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8),
                                                              borderSide: BorderSide(
                                                                  color: theme
                                                                      .primaryColor),
                                                            ),
                                                            focusedBorder:
                                                                OutlineInputBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8),
                                                              borderSide: BorderSide(
                                                                  color: theme
                                                                      .primaryColor,
                                                                  width: 2.0),
                                                            ),
                                                            isDense: true,
                                                            contentPadding:
                                                                EdgeInsets
                                                                    .symmetric(
                                                              vertical: Screens
                                                                      .padingHeight(
                                                                          context) *
                                                                  0.016,
                                                              horizontal: 5,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      SizedBox(
                                                        height:
                                                            Screens.padingHeight(
                                                                    context) *
                                                                0.01,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                      Container(
                                        child: Text(
                                          "Remarks : ",
                                          style: theme.textTheme.bodyMedium!
                                              .copyWith(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.bold,
                                                  color: theme.primaryColor),
                                        ),
                                      ),
                                      SizedBox(
                                        height:
                                            Screens.padingHeight(context) * 0.005,
                                      ),
                                      Container(
                                        child: TextFormField(
                                          minLines: 3,
                                          maxLines: 5,
                                          validator: (v) {
                                            if (v!.isEmpty) {
                                              return "*Required Remarks ";
                                            }
                                            return null;
                                          },
                                          controller: context
                                              .read<Newvehicleinregcontroller>()
                                              .mycontroller[3],
                                          onEditingComplete: () {},
                                          decoration: InputDecoration(
                                            floatingLabelAlignment:
                                                FloatingLabelAlignment.start,
              
                                            // floatingLabelAlignment: FloatingLabelAlignment.start,
              
                                            hintStyle: TextStyle(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 13,
                                            ),
                                            // hintText: "Remarks",
                                            filled: true,
                                            fillColor: Colors.grey[200],
                                            errorBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              borderSide: BorderSide(
                                                  color: theme.primaryColor),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              borderSide: BorderSide(
                                                  color: theme.primaryColor),
                                            ),
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              borderSide: BorderSide(
                                                  color: theme.primaryColor),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              borderSide: BorderSide(
                                                  color: theme.primaryColor,
                                                  width: 2.0),
                                            ),
                                            isDense: true,
                                            contentPadding: EdgeInsets.symmetric(
                                              vertical:
                                                  Screens.padingHeight(context) *
                                                      0.016,
                                              horizontal: 5,
                                            ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        height:
                                            Screens.padingHeight(context) * 0.01,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: Screens.padingHeight(context) * 0.01,
                            ),
                            Container(
                              height: Screens.padingHeight(context) * 0.06,
                              width: Screens.width(context),
                              child: ElevatedButton(
                                  onPressed: context
                                              .watch<Newvehicleinregcontroller>()
                                              .finalloading ==
                                          true
                                      ? () {}
                                      : () {
                                          setState(() {
                                            context
                                                .read<Newvehicleinregcontroller>()
                                                .finalvalidate(context);
                                          });
                                        },
                                  child: context
                                              .watch<Newvehicleinregcontroller>()
                                              .finalloading ==
                                          true
                                      ? Center(
                                          child: SpinKitThreeBounce(
                                            size: Screens.width(context) * 0.1,
                                            color: Colors.white,
                                          ),
                                        )
                                      : Text("Save")),
                            ),
                            Padding(
                              padding: MediaQuery.of(context).viewInsets,
                            ),
                          ],
                        ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> listContainercivilloft(ThemeData theme) {
    return List.generate(
      context.read<Newvehicleinregcontroller>().civilloftmenu.length,
      (int index) {
        return GestureDetector(
          onTap: () {
            setState(() {
              context.read<Newvehicleinregcontroller>().selectedcivilloft(
                  context
                      .read<Newvehicleinregcontroller>()
                      .civilloftmenu[index]
                      .toString());
            });
          },
          child: Container(
            decoration: BoxDecoration(),
            child: Row(
              mainAxisSize: MainAxisSize.min, // Prevents full width expansion
              children: [
                Radio(
                  value: context
                      .read<Newvehicleinregcontroller>()
                      .civilloftmenu[index],
                  groupValue: context
                      .read<Newvehicleinregcontroller>()
                      .currentcivilloft,
                  activeColor: theme.colorScheme.primary,
                  onChanged: (value) {
                    setState(() {
                      context
                          .read<Newvehicleinregcontroller>()
                          .selectedcivilloft(value.toString());
                    });
                  },
                ),
                Text(
                  "${context.read<Newvehicleinregcontroller>().civilloftmenu[index]}",
                  style: theme.textTheme.bodyMedium!.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ).toList();
  }
}
