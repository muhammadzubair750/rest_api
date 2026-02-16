import 'package:flutter/material.dart';
import 'package:rest_api/routes/app_routes.dart';
import 'package:rest_api/routes/route_names.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Rest API',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: RouteNames.signup,
      routes: AppRoutes.routes,
    );
  }
}

