import 'package:flutter/material.dart';
import 'package:flutter_nhom2_buoi7_hoconl/DetailScreen.dart';
import 'package:flutter_nhom2_buoi7_hoconl/bmi_app.dart';
import 'package:flutter_nhom2_buoi7_hoconl/color_app.dart';
import 'package:flutter_nhom2_buoi7_hoconl/counter_app.dart';
import 'package:flutter_nhom2_buoi7_hoconl/feedback_app.dart';
import 'package:flutter_nhom2_buoi7_hoconl/form_%20register_app.dart';
import 'package:flutter_nhom2_buoi7_hoconl/form_app.dart';
import 'package:flutter_nhom2_buoi7_hoconl/home_screen.dart';
import 'package:flutter_nhom2_buoi7_hoconl/layout_screen.dart';
import 'package:flutter_nhom2_buoi7_hoconl/loginprofile/login_screen.dart';
import 'package:flutter_nhom2_buoi7_hoconl/my_app.dart';
import 'package:flutter_nhom2_buoi7_hoconl/my_home_page.dart';
import 'package:flutter_nhom2_buoi7_hoconl/my_product.dart';
import 'package:flutter_nhom2_buoi7_hoconl/newapi/detail_screen.dart';
import 'package:flutter_nhom2_buoi7_hoconl/newapi/home_screen1.dart';
import 'package:flutter_nhom2_buoi7_hoconl/product_detail.dart';


class HomePage extends StatelessWidget {
  const HomePage({super.key});

 @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Danh sách bài tập")),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.greenAccent),
              child: Center(
              child: Text(
                "BÀI TẬP FLUTTER",
                style: TextStyle(color: Colors.black, fontSize: 18),
              ),
            ),
          ),

            ListTile(
              leading: const Icon(Icons.login),
              title: const Text("Bài 1:"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const MyHomePage()),
                );
              },
            ),

            ListTile(
              leading: const Icon(Icons.login),
              title: const Text("Bài 2:"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const HomeScreen()),
                );
              },
            ),

            ListTile(
              leading: const Icon(Icons.login),
              title: const Text("Bài 3: "),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const LayoutScreen()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.login),
              title: const Text("Bài 4: "),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const Detailscreen()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.login),
              title: const Text("Bài 5: Feedback"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const FeedbackApp()),
                );
              },
            ),
             
            ListTile(
              leading: const Icon(Icons.login),
              title: const Text("Bài 6: Login"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const FormApp()),
                );
              },
            ),ListTile(
              leading: const Icon(Icons.login),
              title: const Text("Bài 7: Register"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const FormregisterApp()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.login),
              title: const Text("Bài 8: BMI"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const BmiApp()),
                );
              },
            ),
            
            
            ListTile(
              leading: const Icon(Icons.login),
              title: const Text("Bài 9: Ứng dụng đổi màu"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ColorChangerApp()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.login),
              title: const Text("Bài 10: Ứng dụng đếm số"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CounterApp()),
                );
              },
            ),
              ListTile(
              leading: const Icon(Icons.login),
              title: const Text("Bài 11: Web API "),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const MyProduct()),
                );
              },
            ),
             ListTile(
              leading: const Icon(Icons.login),
              title: const Text("Bài 12: New API  "),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const HomeScreen1()),
                );
              },
            ),
                           ListTile(
              leading: const Icon(Icons.login),
              title: const Text("Bài 13: Login and Profile"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => LoginScreen()),
                );
              },
            ),
          ],
        ),
      ),
      body: const Center(
        child: Text(
          "Chọn bài trong Drawer",
          style: TextStyle(fontSize: 10),
        ),
      ),
    );
  }
}