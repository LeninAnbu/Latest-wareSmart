import 'dart:developer';

import 'package:WareSmart/constant/Screen.dart';
import 'package:WareSmart/controller/VehicleInRegController/NewVehicleInRegController.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class dialogpage extends StatefulWidget {
  const dialogpage({super.key});

  @override
  State<dialogpage> createState() => _dialogpageState();
}

class _dialogpageState extends State<dialogpage> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
      child: WillPopScope(
        onWillPop: () async => false,
        child: Container(
          decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(30),
              )),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: Screens.width(context) * 0.05,
                      vertical: Screens.padingHeight(context) * 0.01,
                    ),
                    child: InkWell(
                        onTap: context
                                    .watch<Newvehicleinregcontroller>()
                                    .attachloading ==
                                true
                            ? () {
                                log("waittttt");
                              }
                            : () {
                                setState(() {
                                  Navigator.pop(context);
                                });
                              },
                        child: Container(
                            padding: EdgeInsets.all(1),
                            decoration: BoxDecoration(
                                shape: BoxShape.circle, color: Colors.red),
                            child: Icon(
                              Icons.close_sharp,
                              color: Colors.white,
                              size: 20,
                            ))),
                  )
                ],
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: Screens.width(context) * 0.1,
                  vertical: Screens.padingHeight(context) * 0.02,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: Screens.width(context) * 0.1,
                        ),
                        Column(
                          children: [
                            InkWell(
                              onTap: () {
                                setState(() {
                                  context
                                      .read<Newvehicleinregcontroller>()
                                      .selectattachmentID(context, setState);
                                });
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: Screens.width(context) * 0.05,
                                  vertical:
                                      Screens.padingHeight(context) * 0.02,
                                ),
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(8)),
                                child: Icon(
                                  Icons.filter,
                                  size: 25,
                                  color: Colors.blue,
                                ),
                              ),
                            ),
                            SizedBox(
                              height: Screens.padingHeight(context) * 0.01,
                            ),
                            Container(
                              child: Text(
                                "Gallery",
                                style: theme.textTheme.bodyMedium!.copyWith(
                                    fontSize: 13, fontWeight: FontWeight.w500),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          width: Screens.width(context) * 0.2,
                        ),
                        Column(
                          children: [
                            InkWell(
                              onTap: () {
                                setState(() {
                                  context
                                      .read<Newvehicleinregcontroller>()
                                      .imagetoBinary(context, setState);
                                });
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: Screens.width(context) * 0.05,
                                  vertical:
                                      Screens.padingHeight(context) * 0.02,
                                ),
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(8)),
                                child: Icon(Icons.photo_camera,
                                    size: 25, color: Colors.pink),
                              ),
                            ),
                            SizedBox(
                              height: Screens.padingHeight(context) * 0.01,
                            ),
                            Container(
                              child: Text(
                                "Camera",
                                style: theme.textTheme.bodyMedium!.copyWith(
                                    fontSize: 13, fontWeight: FontWeight.w500),
                              ),
                            ),
                          ],
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
