import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:http/http.dart' as http;
import 'package:WareSmart/Services/VehicleInApi/AttachmentApi.dart';
import 'package:WareSmart/Services/VehicleInApi/POstVehicleApi.dart';
import 'package:WareSmart/constant/Screen.dart';
import 'package:WareSmart/constant/constantRoutes.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

class Newvehicleinregcontroller extends ChangeNotifier {
  
  FilePickerResult? IDresult;
  selectattachmentID(BuildContext context, Function st) async {
   
  st((){
         attachloading=true;
    notifyListeners();
  
});
      
    List<File> IDfilesz = [];
    // log(files.length.toString());

    IDresult = await FilePicker.platform
        .pickFiles(allowMultiple: true, 
        type: FileType.custom,
         allowedExtensions: ['jpg', 'jpeg', 'png', 'pdf', 'doc', 'docx', 'xls', 'xlsx'],
        // type: FileType.image
        );
        
        if(IDresult ==null) {
          st((){
attachloading=false;
          });
             
        return;
        }
st((){
  showDialog(
      context: context, 
        barrierDismissible: false,
      builder: (_){
        final theme =Theme.of(context);
        return WillPopScope(
          onWillPop: ()async=>false,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
            //  Text("hiii"),
              
              SpinKitThreeBounce(
                            size: Screens.width(context) * 0.1,
                            color: theme.primaryColor,
                          ),
            ],
          ),
        );
      }
      );
          });
          st((){
 Navigator.pop(context);
 attachloading=false;
  notifyListeners();
  });
 
     if (filedata.isEmpty) {
        files.clear();
        filedata.clear();

        notifyListeners();
      }

      // log("filedata::" + filedata.length.toString());

      IDfilesz = IDresult!.paths.map((path) => File(path!)).toList();

      // int remainingSlots = 5 - files.length;
      // if (files.length <= 5) {
        for (int i = 0; i < IDfilesz.length; i++) {
          files.add(IDfilesz[i]);
          // log("Files Lenght :::::" + files.length.toString());
          List<int> intdata = IDfilesz[i].readAsBytesSync();
          st(() {
            filedata.add(FilesData(Veh_RegEntry: "",
                fileBytes: base64Encode(intdata), fileName: IDfilesz[i].path));
          });

          notifyListeners();
        }

  
        notifyListeners();
      // }
 st((){
  // Navigator.pop(context);
         attachloading=false;
    notifyListeners();
  
});
      Navigator.pop(context);
      notifyListeners(); 
   
        

   

    notifyListeners();
  }
  bool isPressed = false;
  int? Docnentrymain=null;
  showdialogback(BuildContext context) async {
    isPressed = true;
    notifyListeners();
    final audio = AudioPlayer();

    await audio.stop();

    await audio.setAsset("Asset/scan_serial_wrong.mp3");
    showDialog(
        context: context,
        builder: (_) {
          final theme = Theme.of(context);

          audio.play();
          return StatefulBuilder(builder: (context, setst) {
            return WillPopScope(
              onWillPop: () async => false,
              child: AlertDialog(
                contentPadding: EdgeInsets.all(0),
                content: Container(
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(5),
                    topRight: Radius.circular(5),
                  )),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                            color: theme.primaryColor,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(5),
                              topRight: Radius.circular(5),
                            )),
                        width: Screens.width(context),
                        height: Screens.padingHeight(context) * 0.05,
                        alignment: Alignment.center,
                        child: Text(
                          "Alert",
                          style: theme.textTheme.bodyMedium!
                              .copyWith(color: Colors.white),
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.all(8),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                                child: Text(
                              "Do you want go back without saving anything??",
                              textAlign: TextAlign.center,
                            )),
                            SizedBox(
                              height: Screens.padingHeight(context) * 0.02,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                ElevatedButton(
                                    onPressed: () {
                                      setst(() {
                                        isPressed = false;
                                        notifyListeners();
                                        Navigator.pop(context);
                                        
                                        FocusScope.of(context).unfocus();
                                          Get.offAllNamed(ConstantRoutes.vehicleinregmain);
                                       
                                      });
                                    },
                                    child: Text("Yes")),
                                SizedBox(
                                  width: Screens.width(context) * 0.02,
                                ),
                                ElevatedButton(
                                    onPressed: () {
                                      setst(() {
                                        isPressed = false;
                                        notifyListeners();
                                        Navigator.pop(context);
                                      });
                                    },
                                    child: Text("No"))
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
          });
        });
  }
   List civilloftmenu = [
    'Purchase',
    'Transfer',
    'Sales Return',
    'Empty for Delivery'
  ];
  bool iscomeforEdit = false;
  bool? initialloading =false;
  checkcomefrom(Function st) async {
    await clearAll();
    notifyListeners();
    if (iscomefrommain.isNotEmpty) {
      iscomeforEdit = true;
    
      mapvaluesfrom(st);
      notifyListeners();
    }
  }

  mapvaluesfrom(Function st) {
    st((){
initialloading=true;
      notifyListeners();
    
    });
      mycontroller[0].text = iscomefrommain[1].toString();
    currentcivilloft =iscomefrommain[0]=='4'?"Empty for Delivery": iscomefrommain[0]=='3'?"Sales Return":iscomefrommain[0]=='2'?"Transfer":iscomefrommain[0]=='1'?"Purchase":"";
    mycontroller[3].text = iscomefrommain[2].toString();
    mycontroller[1].text = iscomefrommain[3].toString();
    mycontroller[2].text = iscomefrommain[4].toString();
    mycontroller[6].text = iscomefrommain[5].toString();
    mycontroller[7].text = iscomefrommain[6].toString();
    mycontroller[8].text = iscomefrommain[7].toString();
    Docnentrymain=int.parse(iscomefrommain[10].toString());
    if (iscomefrommain[8] != null && iscomefrommain[8].isNotEmpty) {
      addImageFromUrl33(iscomefrommain[8], st);
    }
    if (iscomefrommain[9] != null && iscomefrommain[9].isNotEmpty) {
      addImageFromUrl22(iscomefrommain[9], st);
    }
    if (editattachement.isNotEmpty) {
      for (int i = 0; i < editattachement.length; i++) {
        addImageFromUrl(editattachement[i], st);
      }
    }
    iscomefrommain.clear();
    editattachement.clear();
initialloading=false;
    notifyListeners();
  }
Future<bool> isValidImageUrl(String url) async {
  try {
    final uri = Uri.tryParse(url);

    if (uri == null || !uri.isAbsolute) {
      return false; // invalid format
    }

    final response = await http.head(uri);

    if (response.statusCode != 200) {
      return false; 
    }

    final contentType = response.headers['content-type'];

    if (contentType == null || !contentType.startsWith("image/")) {
      return false; // URL is not an image
    }

    return true;
  } catch (e) {
    return false; 
  }
}
  Future addImageFromUrl(Editattachement attachment, Function setst) async {

 if (attachment.AttachUrl == null || attachment.AttachUrl!.isEmpty) return;

final url = attachment.AttachUrl!;
final ext = url.split('.').last.toLowerCase();

// Download the file from URL
File fileFromUrl = await urlToFile(url);
List<int> bytes = await fileFromUrl.readAsBytes();
String base64Str = base64Encode(bytes);

// Full path
String filePath = fileFromUrl.path;

// Optional: just the name for display
String displayName = fileFromUrl.path.split('/').last;

setst(() {
  files.add(fileFromUrl);
  filedata.add(FilesData(
    Veh_RegEntry: "",
    fileBytes: base64Str,
    fileName: filePath, // full path for PDFs and other files
    // optional: displayName: displayName,
  ));
});
  //     bool ok = await isValidImageUrl(imageUrl.AttachUrl.toString());
  //     if (!ok) {
  //   // showtoastInw("Invalid or unreachable image URL");
  //   return;
  // }
  //   File fileFromUrl = await urlToFile(imageUrl.AttachUrl.toString());

  //   List<int> bytes = await fileFromUrl.readAsBytes();
  //   String base64Str = base64Encode(bytes);

  //   String fileName = fileFromUrl.path.split('/').last;

  //   setst(() {
  //     files.add(fileFromUrl);
  //     filedata.add(FilesData(
  //       Veh_RegEntry: imageUrl.Veh_RegEntry,
  //       fileBytes: base64Str,
  //       fileName: fileFromUrl.path,
  //     ));
  //   });

    notifyListeners();
  }

  Future addImageFromUrl22(String imageUrl, Function setst) async {
       bool ok = await isValidImageUrl(imageUrl.toString());
      if (!ok) {
    // showtoastInw("Invalid or unreachable image URL");
    return;
  }
    File fileFromUrl = await urlToFile(imageUrl);

    List<int> bytes = await fileFromUrl.readAsBytes();
    String base64Str = base64Encode(bytes);

    String fileName = fileFromUrl.path.split('/').last;

    setst(() {
      files22.add(fileFromUrl);
      filedata22.add(FilesData22(
        fileBytes: base64Str,
        fileName: fileFromUrl.path,
      ));
    });

    notifyListeners();
  }

  Future<File> urlToFile(String imageUrl) async {
    final response = await http.get(Uri.parse(imageUrl));

    final dir = await getTemporaryDirectory();
    String fileName = imageUrl.split('/').last;

    File file = File("${dir.path}/$fileName");

    await file.writeAsBytes(response.bodyBytes);

    return file;
  }

  Future addImageFromUrl33(String imageUrl, Function setst) async {
       bool ok = await isValidImageUrl(imageUrl.toString());
      if (!ok) {
    // showtoastInw("Invalid or unreachable image URL");
    return;
  }
    File fileFromUrl = await urlToFile(imageUrl);

    List<int> bytes = await fileFromUrl.readAsBytes();
    String base64Str = base64Encode(bytes);

    String fileName = fileFromUrl.path.split('/').last;

    setst(() {
      files33.add(fileFromUrl);
      filedata33.add(FilesData33(
        fileBytes: base64Str,
        fileName: fileFromUrl.path,
      ));
    });

    notifyListeners();
  }

  init() async {
    await clearAll();
    notifyListeners();
  }

  static List<Editattachement> editattachement = [];
  static List<String> iscomefrommain = [];
  List<GlobalKey<FormState>> formkey =
      new List.generate(6, (i) => new GlobalKey<FormState>());
  List<TextEditingController> mycontroller =
      List.generate(50, (i) => TextEditingController());
  String? currentcivilloft = null;
  selectedcivilloft(String index) {
    currentcivilloft = index;
    notifyListeners();
  }

  clearAll() {
    Docnentrymain=null;
    isPressed = false;
    initialloading=false;
    iscomeforEdit = false;
    filedata33.clear();
    notifyListeners();
    files33.clear();
    notifyListeners();
    filedata22.clear();
    notifyListeners();
    files22.clear();
    notifyListeners();
    currentcivilloft = '';
    mycontroller[0].clear();
    mycontroller[1].clear();
    mycontroller[2].clear();
    mycontroller[3].clear();
    mycontroller[6].clear();
    mycontroller[7].clear();
    mycontroller[8].clear();
    filedata.clear();
    files.clear();
    filedata22 = [];
    files22 = [];
    finalloading = false;
    checkcamlocation();
    notifyListeners();
  }

  List<File> files22 = [];

  List<File> files33 = [];

  List<FilesData33> filedata33 = [];
  List<FilesData22> filedata22 = [];
  List<File> files = [];

  List<FilesData> filedata = [];
  delnotgoodimageshow1(String fileBytes) {
    Uint8List imageBytes = base64Decode(fileBytes);

    return imageBytes;
  }

  showtoastInw(String message) {
    Fluttertoast.cancel();

    notifyListeners();

    Fluttertoast.showToast(
        msg: "$message",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 0,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 14.0);
  }

  List<SendReqdata> reqdata = [];
  List<Attachments> attachment = [];
 
  bool finalloading = false;
  finalvalidate(BuildContext context) async {
    if (formkey[0].currentState!.validate()) {
      reqdata.clear();
      attachment.clear();
      notifyListeners();
      if (currentcivilloft == null || currentcivilloft!.isEmpty) {
        showtoastInw("Select Purpose ..!!");
        notifyListeners();
      } else if (filedata22.isEmpty) {
        showtoastInw("Add Vehicle Photo ..!!");
        notifyListeners();
      }
      //  else if (filedata.isEmpty) {
      //   showtoastInw("Add Attachments ..!!");
      //   notifyListeners();
      // }
       else {
        if(iscomeforEdit ==true){
            if (currentcivilloft == "Empty for Delivery") {
          if (filedata33.isEmpty) {
            showtoastInw("Add KM Reading Photo ..!!");
            notifyListeners();
          } else {
            finalloading = true;
            notifyListeners();
            String? KMReadingpic = '';
            KMReadingpic = '';
            String? vechilcleprofilepic = '';
            vechilcleprofilepic = '';
            if (filedata33.isNotEmpty) {
              await AttachmentApiApi.getData(filedata33[0].fileName)
                  .then((value) {
                if (value == 'No Data Found..!!') {
                  notifyListeners();
                } else {
                  KMReadingpic = value;
                }
              });
            }
            if (filedata22.isNotEmpty) {
              await AttachmentApiApi.getData(filedata22[0].fileName)
                  .then((value) {
                if (value == 'No Data Found..!!') {
                  notifyListeners();
                } else {
                  vechilcleprofilepic = value;
                }
              });
            }
            attachment.clear();
            notifyListeners();
            if (filedata.isNotEmpty) {
              for (int i = 0; i < filedata.length; i++) {
                await AttachmentApiApi.getData(filedata[i].fileName)
                    .then((value) {
                  if (value == 'No Data Found..!!') {
                    notifyListeners();
                  } else {
                    attachment.add(Attachments(
                        attachUrl: value,
                        veh_RegEntry:filedata[i].Veh_RegEntry !=null&& filedata[i].Veh_RegEntry!.isNotEmpty?filedata[i].Veh_RegEntry:""
                        ));
                    notifyListeners();
                  }
                });
              }
            }
            reqdata.add(SendReqdata(
              docentry: Docnentrymain,
                driverName: mycontroller[6].text,
                driverMobile: mycontroller[7].text,
                startingKM: mycontroller[8].text,
                startingKMUrl: KMReadingpic,
                attachment: attachment,
                docRef: null,
                fromParty: null,
                purpose: currentcivilloft == "Purchase"
                    ? 1
                    : currentcivilloft == "Transfer"
                        ? 2
                        : currentcivilloft == "Sales Return"
                            ? 3
                            : currentcivilloft == "Empty for Delivery"
                                ? 4
                                : 0,
                remarks: mycontroller[3].text,
                status: 1,
                vehicleImgUrl: vechilcleprofilepic,
                vehicleNo: mycontroller[0].text));
            await VehicleInSaveApi.getData(reqdata).then((value) {
              if (value.stcode! >= 200 && value.stcode! <= 210) {
                finalloading = false;
                notifyListeners();
                final audio = AudioPlayer();

                audio.setAsset("Asset/next_click.mp3");
                audio.play();
                //  savelistinwardState().  playsound("next_click");
                showdialogsave(context, "Asset/check.png", "Success",
                    value.exception.toString());
              } else if (value.stcode! >= 400 && value.stcode! <= 410) {
                finalloading = false;
                notifyListeners();
                final audio = AudioPlayer();
                audio.setAsset("Asset/Invalid_bin.mp3");
                audio.play();
                //  savelistinwardState().    playsound("Invalid_bin");
                showdialogsave(context, "Asset/cancel.png", "Failed",
                    "${value.message}..${value.exception.toString()}");
              } else {
                if (value.exception!.contains("Network is unreachable")) {
                  finalloading = false;
                  final audio = AudioPlayer();
                  audio.setAsset("Asset/Invalid_bin.mp3");
                  audio.play();
                  // savelistinwardState(). playsound("Invalid_bin");
                  showdialogsave(context, "Asset/cancel.png", "Failed",
                      "Network Issue..Try again Later..!!");
                  // inwexception2 =
                  //     "'${value.stcode!}..!!Network Issue..\nTry again Later..!!";
                  notifyListeners();
                } else {
                  finalloading = false;
                  final audio = AudioPlayer();
                  audio.setAsset("Asset/Invalid_bin.mp3");
                  audio.play();
                  // savelistinwardState().  playsound("Invalid_bin");
                  showdialogsave(context, "Asset/cancel.png", "Failed",
                      "${value.stcode}..${value.exception}..!!");

                  // inwexception2 = "${value.stcode}..${value.exception}..!!";
                  notifyListeners();
                }
              }
            });
          }
        } else {
          finalloading = true;
          notifyListeners();
          String? vechilcleprofilepic = '';
          vechilcleprofilepic = '';
          if (filedata22.isNotEmpty) {
            await AttachmentApiApi.getData(filedata22[0].fileName)
                .then((value) {
              if (value == 'No Data Found..!!') {
                notifyListeners();
              } else {
                vechilcleprofilepic = value;
              }
            });
          }
          attachment.clear();
          notifyListeners();
          if (filedata.isNotEmpty) {
            for (int i = 0; i < filedata.length; i++) {
              await AttachmentApiApi.getData(filedata[i].fileName)
                  .then((value) {
                if (value == 'No Data Found..!!') {
                  notifyListeners();
                } else {
                  attachment.add(Attachments(
                      attachUrl: value,
                      veh_RegEntry:filedata[i].Veh_RegEntry !=null&& filedata[i].Veh_RegEntry!.isNotEmpty?filedata[i].Veh_RegEntry:""
                       ));
                  notifyListeners();
                }
              });
            }
          }
          reqdata.add(SendReqdata(
               docentry: Docnentrymain,
              driverName: null,
              driverMobile: null,
              startingKM: null,
              startingKMUrl: null,
              attachment: attachment,
              docRef:
                  mycontroller[2].text.isEmpty ? null : mycontroller[2].text,
              fromParty: mycontroller[1].text,
              purpose: currentcivilloft == "Purchase"
                  ? 1
                  : currentcivilloft == "Transfer"
                      ? 2
                      : currentcivilloft == "Sales Return"
                          ? 3
                          : currentcivilloft == "Empty for Delivery"
                              ? 4
                              : 0,
              remarks: mycontroller[3].text,
              status: 1,
              vehicleImgUrl: vechilcleprofilepic,
              vehicleNo: mycontroller[0].text));
          await VehicleInSaveApi.getData(reqdata).then((value) {
            if (value.stcode! >= 200 && value.stcode! <= 210) {
              finalloading = false;
              notifyListeners();
              final audio = AudioPlayer();

              audio.setAsset("Asset/next_click.mp3");
              audio.play();
              //  savelistinwardState().  playsound("next_click");
              showdialogsave(context, "Asset/check.png", "Success",
                  value.exception.toString());
            } else if (value.stcode! >= 400 && value.stcode! <= 410) {
              finalloading = false;
              notifyListeners();
              final audio = AudioPlayer();
              audio.setAsset("Asset/Invalid_bin.mp3");
              audio.play();
              //  savelistinwardState().    playsound("Invalid_bin");
              showdialogsave(context, "Asset/cancel.png", "Failed",
                  "${value.message}..${value.exception.toString()}");
            } else {
              if (value.exception!.contains("Network is unreachable")) {
                finalloading = false;
                final audio = AudioPlayer();
                audio.setAsset("Asset/Invalid_bin.mp3");
                audio.play();
                // savelistinwardState(). playsound("Invalid_bin");
                showdialogsave(context, "Asset/cancel.png", "Failed",
                    "Network Issue..Try again Later..!!");
                // inwexception2 =
                //     "'${value.stcode!}..!!Network Issue..\nTry again Later..!!";
                notifyListeners();
              } else {
                finalloading = false;
                final audio = AudioPlayer();
                audio.setAsset("Asset/Invalid_bin.mp3");
                audio.play();
                // savelistinwardState().  playsound("Invalid_bin");
                showdialogsave(context, "Asset/cancel.png", "Failed",
                    "${value.stcode}..${value.exception}..!!");

                // inwexception2 = "${value.stcode}..${value.exception}..!!";
                notifyListeners();
              }
            }
          });
        }

        }else{
  if (currentcivilloft == "Empty for Delivery") {
          if (filedata33.isEmpty) {
            showtoastInw("Add KM Reading Photo ..!!");
            notifyListeners();
          } else {
            finalloading = true;
            notifyListeners();
            String? KMReadingpic = '';
            KMReadingpic = '';
            String? vechilcleprofilepic = '';
            vechilcleprofilepic = '';
            if (filedata33.isNotEmpty) {
              await AttachmentApiApi.getData(filedata33[0].fileName)
                  .then((value) {
                if (value == 'No Data Found..!!') {
                  notifyListeners();
                } else {
                  KMReadingpic = value;
                }
              });
            }
            if (filedata22.isNotEmpty) {
              await AttachmentApiApi.getData(filedata22[0].fileName)
                  .then((value) {
                if (value == 'No Data Found..!!') {
                  notifyListeners();
                } else {
                  vechilcleprofilepic = value;
                }
              });
            }
            attachment.clear();
            notifyListeners();
            if (filedata.isNotEmpty) {
              for (int i = 0; i < filedata.length; i++) {
                await AttachmentApiApi.getData(filedata[i].fileName)
                    .then((value) {
                  if (value == 'No Data Found..!!') {
                    notifyListeners();
                  } else {
                    attachment.add(Attachments(
                        attachUrl: value,
                        veh_RegEntry: ""));
                    notifyListeners();
                  }
                });
              }
            }
            reqdata.add(SendReqdata(
              docentry: 0,
                driverName: mycontroller[6].text,
                driverMobile: mycontroller[7].text,
                startingKM: mycontroller[8].text,
                startingKMUrl: KMReadingpic,
                attachment: attachment,
                docRef: null,
                fromParty: null,
                purpose: currentcivilloft == "Purchase"
                    ? 1
                    : currentcivilloft == "Transfer"
                        ? 2
                        : currentcivilloft == "Sales Return"
                            ? 3
                            : currentcivilloft == "Empty for Delivery"
                                ? 4
                                : 0,
                remarks: mycontroller[3].text,
                status: 1,
                vehicleImgUrl: vechilcleprofilepic,
                vehicleNo: mycontroller[0].text));
            await VehicleInSaveApi.getData(reqdata).then((value) {
              if (value.stcode! >= 200 && value.stcode! <= 210) {
                finalloading = false;
                notifyListeners();
                final audio = AudioPlayer();

                audio.setAsset("Asset/next_click.mp3");
                audio.play();
                //  savelistinwardState().  playsound("next_click");
                showdialogsave(context, "Asset/check.png", "Success",
                    value.exception.toString());
              } else if (value.stcode! >= 400 && value.stcode! <= 410) {
                finalloading = false;
                notifyListeners();
                final audio = AudioPlayer();
                audio.setAsset("Asset/Invalid_bin.mp3");
                audio.play();
                //  savelistinwardState().    playsound("Invalid_bin");
                showdialogsave(context, "Asset/cancel.png", "Failed",
                    "${value.message}..${value.exception.toString()}");
              } else {
                if (value.exception!.contains("Network is unreachable")) {
                  finalloading = false;
                  final audio = AudioPlayer();
                  audio.setAsset("Asset/Invalid_bin.mp3");
                  audio.play();
                  // savelistinwardState(). playsound("Invalid_bin");
                  showdialogsave(context, "Asset/cancel.png", "Failed",
                      "Network Issue..Try again Later..!!");
                  // inwexception2 =
                  //     "'${value.stcode!}..!!Network Issue..\nTry again Later..!!";
                  notifyListeners();
                } else {
                  finalloading = false;
                  final audio = AudioPlayer();
                  audio.setAsset("Asset/Invalid_bin.mp3");
                  audio.play();
                  // savelistinwardState().  playsound("Invalid_bin");
                  showdialogsave(context, "Asset/cancel.png", "Failed",
                      "${value.stcode}..${value.exception}..!!");

                  // inwexception2 = "${value.stcode}..${value.exception}..!!";
                  notifyListeners();
                }
              }
            });
          }
        } else {
          finalloading = true;
          notifyListeners();
          String? vechilcleprofilepic = '';
          vechilcleprofilepic = '';
          if (filedata22.isNotEmpty) {
            await AttachmentApiApi.getData(filedata22[0].fileName)
                .then((value) {
              if (value == 'No Data Found..!!') {
                notifyListeners();
              } else {
                vechilcleprofilepic = value;
              }
            });
          }
          attachment.clear();
          notifyListeners();
          if (filedata.isNotEmpty) {
            for (int i = 0; i < filedata.length; i++) {
              await AttachmentApiApi.getData(filedata[i].fileName)
                  .then((value) {
                if (value == 'No Data Found..!!') {
                  notifyListeners();
                } else {
                  attachment.add(Attachments(
                      attachUrl: value,
                      veh_RegEntry: ""));
                  notifyListeners();
                }
              });
            }
          }
          reqdata.add(SendReqdata(
               docentry: 0,
              driverName: null,
              driverMobile: null,
              startingKM: null,
              startingKMUrl: null,
              attachment: attachment,
              docRef:
                  mycontroller[2].text.isEmpty ? null : mycontroller[2].text,
              fromParty: mycontroller[1].text,
              purpose: currentcivilloft == "Purchase"
                  ? 1
                  : currentcivilloft == "Transfer"
                      ? 2
                      : currentcivilloft == "Sales Return"
                          ? 3
                          : currentcivilloft == "Empty for Delivery"
                              ? 4
                              : 0,
              remarks: mycontroller[3].text,
              status: 1,
              vehicleImgUrl: vechilcleprofilepic,
              vehicleNo: mycontroller[0].text));
          await VehicleInSaveApi.getData(reqdata).then((value) {
            if (value.stcode! >= 200 && value.stcode! <= 210) {
              finalloading = false;
              notifyListeners();
              final audio = AudioPlayer();

              audio.setAsset("Asset/next_click.mp3");
              audio.play();
              //  savelistinwardState().  playsound("next_click");
              showdialogsave(context, "Asset/check.png", "Success",
                  value.exception.toString());
            } else if (value.stcode! >= 400 && value.stcode! <= 410) {
              finalloading = false;
              notifyListeners();
              final audio = AudioPlayer();
              audio.setAsset("Asset/Invalid_bin.mp3");
              audio.play();
              //  savelistinwardState().    playsound("Invalid_bin");
              showdialogsave(context, "Asset/cancel.png", "Failed",
                  "${value.message}..${value.exception.toString()}");
            } else {
              if (value.exception!.contains("Network is unreachable")) {
                finalloading = false;
                final audio = AudioPlayer();
                audio.setAsset("Asset/Invalid_bin.mp3");
                audio.play();
                // savelistinwardState(). playsound("Invalid_bin");
                showdialogsave(context, "Asset/cancel.png", "Failed",
                    "Network Issue..Try again Later..!!");
                // inwexception2 =
                //     "'${value.stcode!}..!!Network Issue..\nTry again Later..!!";
                notifyListeners();
              } else {
                finalloading = false;
                final audio = AudioPlayer();
                audio.setAsset("Asset/Invalid_bin.mp3");
                audio.play();
                // savelistinwardState().  playsound("Invalid_bin");
                showdialogsave(context, "Asset/cancel.png", "Failed",
                    "${value.stcode}..${value.exception}..!!");

                // inwexception2 = "${value.stcode}..${value.exception}..!!";
                notifyListeners();
              }
            }
          });
        }
        }


      
      }
    }
  }

  showdialogsave(
      BuildContext context, String? image, String title, String body) {
    showDialog(
        context: context,
        builder: (_) {
          final theme = Theme.of(context);
          return StatefulBuilder(builder: (context, setst) {
            return AlertDialog(
              contentPadding: EdgeInsets.all(0),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
              content: Container(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      height: Screens.padingHeight(context) * 0.13,
                      width: Screens.width(context),
                      decoration: BoxDecoration(
                          // color:Colors.green,
                          borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(8),
                              topRight: Radius.circular(8))),
                      child: Center(
                        child: Container(
                          child: Image.asset(
                            "$image", //Asset/check.png
                            height: Screens.padingHeight(context) * 0.1,
                            width: Screens.width(context) * 0.2,
                          ),
                        ),
                      ),
                    ),
                    Container(
                      // height: Screens.padingHeight(context)*0.2,
                      padding: EdgeInsets.symmetric(
                          horizontal: Screens.width(context) * 0.01,
                          vertical: Screens.padingHeight(context) * 0.005),
                      child: Column(
                        children: [
                          Container(
                            child: Text(
                              "$title",
                              textAlign: TextAlign.center,
                              style: theme.textTheme.bodyMedium!.copyWith(
                                  fontWeight: FontWeight.w500, fontSize: 18),
                            ),
                          ),
                          SizedBox(
                            height: Screens.padingHeight(context) * 0.01,
                          ),
                          Container(
                            child: Text(
                              "$body",
                              textAlign: TextAlign.center,
                              style: theme.textTheme.bodyMedium!
                                  .copyWith(fontWeight: FontWeight.normal),
                            ),
                          ),
                          SizedBox(
                            height: Screens.padingHeight(context) * 0.01,
                          ),
                          ElevatedButton(
                              onPressed: () {
                                setst(() {
                                  if (title.contains("Success")) {
                                    Get.offAllNamed(
                                        ConstantRoutes.vehicleinregmain);
                                  } else {
                                    Navigator.pop(context);
                                  }
                                });
                              },
                              child: Text("ok"))
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          });
        });
  }

  Future imagetoBinary3(Function setst) async {
    List<File> filesz = [];
    final image = await ImagePicker().pickImage(source: ImageSource.camera);
    if (image == null) return;
    // files.add(File());
    if (filedata33.isEmpty) {
      filedata33.clear();
      filesz.clear();
    }
    setst(() {
      filesz.add(File(image.path));
    });

    notifyListeners();
    if (filedata33.length < 1) {
      for (int i = 0; i < filesz.length; i++) {
        setst(() {
          files33.add(filesz[i]);
        });
        List<int> intdata = filesz[i].readAsBytesSync();

        String fileName = filesz[i].path.split('/').last;
        String fileBytes = base64Encode(intdata);
        String tempPath = '';

        notifyListeners();

        if (Platform.isAndroid) {
//  Directory tempDir =  await getTemporaryDirectory();

//         log("tempDir::"+tempDir.toString());
          tempPath = (await getExternalStorageDirectory())!.path;
          // String? imagesaver = '$tempPath/$fileName';
        } else if (Platform.isIOS) {
          tempPath = (await getApplicationDocumentsDirectory())!.path;
        }

        String fullPath = '$tempPath/$fileName';
        await filesz[i].copy(fullPath);
        setst(() {
          File(fullPath).writeAsBytesSync(intdata);
        });

        notifyListeners();
        if (Platform.isAndroid) {
          setst(() {
            filedata33.add(
                FilesData33(fileBytes: base64Encode(intdata), fileName: fullPath
                    // files[i].path.split('/').last
                    ));
            notifyListeners();
          });
        } else {
          filedata33.add(
              FilesData33(fileBytes: base64Encode(intdata), fileName: image.path
                  // files[i].path.split('/').last
                  ));
          notifyListeners();
        }
        // filedata.add(
        //     FilesData(fileBytes: base64Encode(intdata), fileName: fullPath));
        notifyListeners();
      }
    } else {
      showtoastInw("More then one image not Allowed");
      notifyListeners();
    }

    // log("filesz lenghthhhhh::::::" + filedata.length.toString());

    // return null;

    notifyListeners();
  }

  Future imagetoBinary2(Function setst) async {
    List<File> filesz = [];
    final image = await ImagePicker().pickImage(source: ImageSource.camera);
    if (image == null) return;
    // files.add(File());
    if (filedata22.isEmpty) {
      filedata22.clear();
      filesz.clear();
    }
    setst(() {
      filesz.add(File(image.path));
    });

    notifyListeners();
    if (filedata22.length < 1) {
      for (int i = 0; i < filesz.length; i++) {
        setst(() {
          files22.add(filesz[i]);
        });
        List<int> intdata = filesz[i].readAsBytesSync();

        String fileName = filesz[i].path.split('/').last;
        String fileBytes = base64Encode(intdata);
        String tempPath = '';

        notifyListeners();

        if (Platform.isAndroid) {
//  Directory tempDir =  await getTemporaryDirectory();

//         log("tempDir::"+tempDir.toString());
          tempPath = (await getExternalStorageDirectory())!.path;
          // String? imagesaver = '$tempPath/$fileName';
        } else if (Platform.isIOS) {
          tempPath = (await getApplicationDocumentsDirectory())!.path;
        }

        String fullPath = '$tempPath/$fileName';
        await filesz[i].copy(fullPath);
        setst(() {
          File(fullPath).writeAsBytesSync(intdata);
        });

        notifyListeners();
        if (Platform.isAndroid) {
          setst(() {
            filedata22.add(
                FilesData22(fileBytes: base64Encode(intdata), fileName: fullPath
                    // files[i].path.split('/').last
                    ));
            notifyListeners();
          });
        } else {
          filedata22.add(
              FilesData22(fileBytes: base64Encode(intdata), fileName: image.path
                  // files[i].path.split('/').last
                  ));
          notifyListeners();
        }
        // filedata.add(
        //     FilesData(fileBytes: base64Encode(intdata), fileName: fullPath));
        notifyListeners();
      }
    } else {
      showtoastInw("More then one image not Allowed");
      notifyListeners();
    }

    // log("filesz lenghthhhhh::::::" + filedata.length.toString());

    // return null;

    notifyListeners();
  }
bool? attachloading=false;
  Future imagetoBinary(BuildContext context,Function setst) async {
   
    List<File> filesz = [];
    final image = await ImagePicker().pickImage(source: ImageSource.camera);
    if (image == null) return;
    // files.add(File());
setst((){
 attachloading=true;
    notifyListeners();
});
    
    if (filedata.isEmpty) {
      filedata.clear();
      filesz.clear();
    }
    setst(() {
      filesz.add(File(image.path));
    });

    notifyListeners();

    for (int i = 0; i < filesz.length; i++) {
      setst(() {
        files.add(filesz[i]);
      });
      List<int> intdata = filesz[i].readAsBytesSync();

      String fileName = filesz[i].path.split('/').last;
      String fileBytes = base64Encode(intdata);
      String tempPath = '';

      notifyListeners();

      if (Platform.isAndroid) {
//  Directory tempDir =  await getTemporaryDirectory();

//         log("tempDir::"+tempDir.toString());
        tempPath = (await getExternalStorageDirectory())!.path;
        // String? imagesaver = '$tempPath/$fileName';
      } else if (Platform.isIOS) {
        tempPath = (await getApplicationDocumentsDirectory())!.path;
      }

      String fullPath = '$tempPath/$fileName';
      await filesz[i].copy(fullPath);
      setst(() {
        File(fullPath).writeAsBytesSync(intdata);
      });

      notifyListeners();
      if (Platform.isAndroid) {
        setst(() {
          filedata.add(FilesData(
              Veh_RegEntry: '',
              fileBytes: base64Encode(intdata),
              fileName: fullPath
              // files[i].path.split('/').last
              ));
          notifyListeners();
        });
      } else {
        filedata.add(FilesData(
            Veh_RegEntry: '',
            fileBytes: base64Encode(intdata),
            fileName: image.path
            // files[i].path.split('/').last
            ));
        notifyListeners();
      }
      // filedata.add(
      //     FilesData(fileBytes: base64Encode(intdata), fileName: fullPath));
      notifyListeners();
    }
    setst((){

    attachloading=false;
    notifyListeners();
    });
    // log("filesz lenghthhhhh::::::" + filedata.length.toString());
  Navigator.pop(context);
    // return null;

    notifyListeners();
  }

  checkcamlocation() async {
    // PermissionStatus permission;

    Map<Permission, PermissionStatus> statuses = await [
      Permission.camera,
    ].request();
    print("checkcamlocation:::" + statuses[Permission.camera].toString());
    if (statuses[Permission.camera] == PermissionStatus.denied ||
        statuses[Permission.camera] == PermissionStatus.permanentlyDenied) {
      //  openAppSettings();
    } else {}
  }
}

class FilesData33 {
  String fileBytes;
  String fileName;
  // String filepath;

  FilesData33({
    required this.fileBytes,
    required this.fileName,
  });
}

class FilesData22 {
  String fileBytes;
  String fileName;
  // String filepath;

  FilesData22({
    required this.fileBytes,
    required this.fileName,
  });
}

class Editattachement {
  int? DocEntry;
  String? Veh_RegEntry;
  String? AttachUrl;
  Editattachement({
    required this.AttachUrl,
    required this.Veh_RegEntry,
    required this.DocEntry,
  });
}

class FilesData {
  String fileBytes;
  String fileName;
  String? Veh_RegEntry;
  // String filepath;

  FilesData({
    required this.Veh_RegEntry,
    required this.fileBytes,
    required this.fileName,
  });
}
