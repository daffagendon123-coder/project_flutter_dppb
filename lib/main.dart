import 'package:coffeeasycoffe2/detail_page.dart';
import 'package:coffeeasycoffe2/home_page.dart';
import 'package:coffeeasycoffe2/login_google_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginGooglePage(),
      theme: ThemeData(
        brightness: Brightness.light, primarySwatch: Colors.amber
      )
    );
  }
}