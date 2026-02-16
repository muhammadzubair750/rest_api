

import 'package:flutter/cupertino.dart';
import 'package:rest_api/routes/route_names.dart';
import 'package:rest_api/screens/home_screen.dart';
import 'package:rest_api/screens/login_screen.dart';
import 'package:rest_api/screens/main_screen.dart';
import 'package:rest_api/screens/product_details_screen.dart';
import 'package:rest_api/screens/signup_screen.dart';

import '../model/all_product_model.dart';


class AppRoutes {
  static Map<String, WidgetBuilder> routes = {
    RouteNames.signup : (context) => SignupScreen(),
    RouteNames.login : (context) => LoginScreen(),
    RouteNames.home : (context) => HomeScreen(),
    RouteNames.details : (context) => ProductDetailScreen(mp: Product(),),
    RouteNames.mainScreen: (context) => MainScreen(),

  };
}