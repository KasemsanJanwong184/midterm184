// lib/screens/detail_screen.dart
import 'package:flutter/material.dart';
import '../models/shirt_model.dart';

class DetailScreen extends StatelessWidget {
  final Shirt shirt;
  const DetailScreen({super.key, required this.shirt});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(getEnumDisplayName(shirt.brand))),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("รูปภาพด้านหน้า", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Center(child: Image.asset(shirt.imagePathFront, errorBuilder: (c, e, s) => const Text("ไม่พบรูปภาพ"))),
            const SizedBox(height: 24),
            
            const Text("รูปภาพด้านหลัง", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Center(child: Image.asset(shirt.imagePathBack, errorBuilder: (c, e, s) => const Text("ไม่พบรูปภาพ"))),
            const Divider(height: 48, thickness: 1),
            
            _buildDetailRow("แบรนด์:", getEnumDisplayName(shirt.brand)),
            _buildDetailRow("ประเภท:", getEnumDisplayName(shirt.type)),
            _buildDetailRow("ไซส์:", getEnumDisplayName(shirt.size)),
            _buildDetailRow("ขนาดรอบอก:", shirt.chestSizeInches),
            _buildDetailRow("ราคา:", "฿${shirt.price.toStringAsFixed(2)}"),
            
            const SizedBox(height: 16),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center, // จัดให้อยู่กลางแนวตั้ง
              children: [
                const Text("จัดจำหน่ายโดย:", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(width: 8),
                // ✅ แก้ไขจุดที่ 1: เพิ่ม Expanded ให้ข้อความชื่อร้าน
                Expanded(
                  child: Text(getEnumDisplayName(shirt.store), style: const TextStyle(fontSize: 16)),
                ),
                const SizedBox(width: 8),
                Image.asset(shirt.storeLogoPath, height: 30, errorBuilder: (c, e, s) => const SizedBox()),
              ],
            )
          ],
        ),
      ),
    );
  }

  // Widget ช่วยสร้างแถวแสดงรายละเอียด
  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start, // จัดชิดบน เผื่อข้อความยาวแล้วขึ้นบรรทัดใหม่
        children: [
          Text(label, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(width: 8),
          // ✅ แก้ไขจุดที่ 2: เพิ่ม Expanded ให้กับค่า (value)
          Expanded(
            child: Text(value, style: const TextStyle(fontSize: 16)),
          ),
        ],
      ),
    );
  }
}