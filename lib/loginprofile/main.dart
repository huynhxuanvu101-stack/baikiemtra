import 'package:flutter/material.dart';
import 'package:flutter_nhom2_buoi7_hoconl/DetailScreen.dart';
import 'package:flutter_nhom2_buoi7_hoconl/bmi_app.dart';
import 'package:flutter_nhom2_buoi7_hoconl/change_color_app.dart';
import 'package:flutter_nhom2_buoi7_hoconl/color_app.dart';
import 'package:flutter_nhom2_buoi7_hoconl/counter_app.dart';
import 'package:flutter_nhom2_buoi7_hoconl/feedback_app.dart';
import 'package:flutter_nhom2_buoi7_hoconl/form_%20register_app.dart';
import 'package:flutter_nhom2_buoi7_hoconl/form_app.dart';
import 'package:flutter_nhom2_buoi7_hoconl/home_screen.dart';
import 'package:flutter_nhom2_buoi7_hoconl/newapi/home_screen1.dart';
import 'package:flutter_nhom2_buoi7_hoconl/layout_screen.dart';
import 'package:flutter_nhom2_buoi7_hoconl/my_app.dart';
import 'package:flutter_nhom2_buoi7_hoconl/my_home_page.dart';
import 'package:flutter_nhom2_buoi7_hoconl/my_product.dart';


void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: ChangeColorApp(),
    );
  }
}