import 'package:class1/configs/colors.dart';
import 'package:class1/configs/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'views/login.dart';
import 'views/registration.dart';

void main() {
  runApp(SchewlApp());
}

class SchewlApp extends StatefulWidget {
  const SchewlApp({super.key});

  @override
  State<SchewlApp> createState() => _SchewlAppState();
}

class _SchewlAppState extends State<SchewlApp> {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginScreen(),
      initialRoute: "/",
      getPages: routes,
    );
  }
}
