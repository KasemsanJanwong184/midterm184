// lib/main.dart
import 'package:flutter/material.dart';
import 'screen/home_screen.dart'; // แก้ไข path เป็น home_screen

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CET STORE 184',
      theme: ThemeData(
        // กำหนดสีหลักของแอปเป็นสีส้ม
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
        // กำหนดพื้นหลังของทุกหน้าเป็นสีขาว
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Itim', // (Optional) แนะนำให้ใช้ฟอนต์ภาษาไทยสวยๆ
        appBarTheme: const AppBarTheme(
          // กำหนด Theme ของ AppBar
          backgroundColor: Color(0xFFFFE0B2), // สีส้มโทนอ่อน (Orange Accent 100)
          foregroundColor: Colors.black, // สีตัวอักษรและไอคอนเป็นสีดำ
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}