import 'package:flutter/material.dart';
import 'package:mobilelab1cet114/screen/item.dart';  // ✅ ใช้ Item ของเสื้อผ้า

void main() {
  runApp(const MyApp()); 
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,  // ซ่อนแถบ debug
      title: "CET App ID:114 - Clothing Store", // ปรับชื่อแอป
      theme: ThemeData(
        primarySwatch: Colors.purple,  // ✅ ธีมหลักโทนม่วง-แฟชั่น
      ),
      home: const Item(),   // ✅ หน้าแรกเป็น Item() ของเสื้อผ้า
    );
  }
}
