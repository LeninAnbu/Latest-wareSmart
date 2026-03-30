import 'package:WareSmart/pages/BinContent/bincontent.dart';
import 'package:WareSmart/pages/BintoBin/bintobin.dart';
import 'package:WareSmart/pages/BintoBin/newBintoBin.dart';
import 'package:WareSmart/pages/BintoBin/newscreen.dart';
import 'package:WareSmart/pages/BintoBinJCo/BintoBinJCo.dart';
import 'package:WareSmart/pages/BintoBinJCo/NewBintransfer.dart';
import 'package:WareSmart/pages/DelReturn/delreturn.dart';
import 'package:WareSmart/pages/Despatch/DespatchJcoscanPage.dart';
import 'package:WareSmart/pages/Despatch/DespatchNewJCO.dart';
import 'package:WareSmart/pages/Despatch/despatch.dart';
import 'package:WareSmart/pages/Despatch/newDespatch.dart';
import 'package:WareSmart/pages/ItemSearch/itemsearch.dart';
import 'package:WareSmart/pages/Pack/pack.dart';
import 'package:WareSmart/pages/Pickup/FranciseScreen/FranciseScondScreen.dart';
import 'package:WareSmart/pages/Pickup/FranciseScreen/initilalscreen.dart';
import 'package:WareSmart/pages/Pickup/detailspage.dart';
import 'package:WareSmart/pages/Pickup/multiQRpage.dart';
import 'package:WareSmart/pages/Pickup/pickup.dart';
import 'package:WareSmart/pages/Putaway/putaway.dart';
import 'package:WareSmart/pages/Vehicle-In-Register/NewVehicleInRegister.dart';
import 'package:WareSmart/pages/Vehicle-In-Register/Vehicle-In-Reg-Main.dart';
import 'package:get/get.dart';
import 'package:WareSmart/constant/constantRoutes.dart';
import 'package:WareSmart/pages/Inward/inwardpage.dart';
import 'package:WareSmart/pages/Inward/inwardsevepage.dart';
import 'package:WareSmart/pages/Login/Loginpage.dart';
import 'package:WareSmart/pages/dashBoard/dashboardPage.dart';

class Routes {
  static List<GetPage> allroutes = [
    GetPage<dynamic>(
        name: ConstantRoutes.login,
        page: () => loginpage(),
        transition: Transition.fade,
        transitionDuration: Duration(seconds: 1)),
    GetPage(
        name: ConstantRoutes.inwardpage,
        page: () => inwardpage(),
        transition: Transition.fade,
        transitionDuration: Duration(seconds: 1)),
        GetPage(
        name: ConstantRoutes.mulitiqrpage,
        page: () => MultiQRpage(),
        transition: Transition.fade,
        transitionDuration: Duration(seconds: 1)),
    GetPage(
        name: ConstantRoutes.dashboard,
        page: () => dashboard(),
        transition: Transition.fade,
        transitionDuration: Duration(seconds: 1)),
    GetPage(
        name: ConstantRoutes.inwardsavepage,
        page: () => savelistinward(),
        transition: Transition.fade,
        transitionDuration: Duration(seconds: 1)),
        GetPage(
        name: ConstantRoutes.putawaypage,
        page: () => Putawaypage(),
        transition: Transition.fade,
        transitionDuration: Duration(seconds: 1)),
        GetPage(
        name: ConstantRoutes.pickupmain,
        page: () => pickup(),
        transition: Transition.fade,
        transitionDuration: Duration(seconds: 1)),
         GetPage(
        name: ConstantRoutes.detailspickup,
        page: () => detailspickup(),
        transition: Transition.fade,
        transitionDuration: Duration(seconds: 1)),
         GetPage(
        name: ConstantRoutes.packmain,
        page: () => pack(),
        transition: Transition.fade,
        transitionDuration: Duration(seconds: 1)),
         GetPage(
        name: ConstantRoutes.bintobinmain,
        page: () => bintobin(),
        transition: Transition.fade,
        transitionDuration: Duration(seconds: 1)),
         GetPage(
        name: ConstantRoutes.delreturnmain,
        page: () => delreturn(),
        transition: Transition.fade,
        transitionDuration: Duration(seconds: 1)),
         GetPage(
        name: ConstantRoutes.despatchmain,
        page: () => despatch(),
        transition: Transition.fade,
        transitionDuration: Duration(seconds: 1)),
         GetPage(
        name: ConstantRoutes.bincontentmain,
        page: () => BinContent(),
        transition: Transition.fade,
        transitionDuration: Duration(seconds: 1)),
         GetPage(
        name: ConstantRoutes.itemsearchmain,
        page: () => ItemSearch(),
        transition: Transition.fade,
        transitionDuration: Duration(seconds: 1)),
         GetPage(
        name: ConstantRoutes.newdespatch,
        page: () => NewDespatch(),
        transition: Transition.fade,
        transitionDuration: Duration(seconds: 1)),
         GetPage(
        name: ConstantRoutes.newscreen,
        page: () => newscreen(),
        transition: Transition.fade,
        transitionDuration: Duration(seconds: 1)),
         GetPage(
        name: ConstantRoutes.Jbintobin,
        page: () => JBintoBin(),
        transition: Transition.fade,
        transitionDuration: Duration(seconds: 1)),
        GetPage(
        name: ConstantRoutes.Jbintobininitial,
        page: () => JCObintobin(),
        transition: Transition.fade,
        transitionDuration: Duration(seconds: 1)),
        GetPage(
        name: ConstantRoutes.vehicleinregmain,
        page: () => VehilcleInRegMain(),
        transition: Transition.fade,
        transitionDuration: Duration(seconds: 1)),
        GetPage(
        name: ConstantRoutes.newvehicleinregmain,
        page: () => Newvehicleinregister(),
        transition: Transition.fade,
        transitionDuration: Duration(seconds: 1)),
        GetPage(
        name: ConstantRoutes.newDespatchjco,
        page: () => NewDespatchJco(),
        transition: Transition.fade,
        transitionDuration: Duration(seconds: 1)),
        GetPage(
        name: ConstantRoutes.newDespatchjcoscanpage,
        page: () => DespatchjcoScanPage(),
        transition: Transition.fade,
        transitionDuration: Duration(seconds: 1)),
        GetPage(
        name: ConstantRoutes.francisefirstpage,
        page: () => Francisefirstpage(),
        transition: Transition.fade,
        transitionDuration: Duration(seconds: 1)),
          GetPage(
        name: ConstantRoutes.francisesecondpage,
        page: () => FranciseSecondPage(),
        transition: Transition.fade,
        transitionDuration: Duration(seconds: 1)),
        
        
        

        
        
        
  ];
}
