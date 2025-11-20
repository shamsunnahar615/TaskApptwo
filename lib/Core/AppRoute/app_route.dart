import 'package:get/get.dart';
import 'package:my_app/View/Screen/Home/home.dart';
import 'package:my_app/View/Screen/Home1/home1.dart';
import 'package:my_app/View/Screen/Onbording/onbording.dart';

import '../../View/Screen/SplashScreen/splash_screen.dart';


class AppRoute{

  static const String splashScreen = "/splashScreen";
  static const String home1 = "/home1";
  static const String onbording = "/onbording";
  static const String home = "/home";





  static List<GetPage>routes=[
    GetPage(name: splashScreen, page: () => SplashScreen()),
    GetPage(name: home1, page: () =>Home1()),
    GetPage(name: onbording, page: () =>Onbording()),
    GetPage(name: home, page: () =>Home()),

  ];
}