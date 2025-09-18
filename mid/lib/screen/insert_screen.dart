// lib/screens/insert_screen.dart
import 'package:flutter/material.dart';
import '../models/shirt_model.dart';

class InsertScreen extends StatefulWidget {
  const InsertScreen({super.key});

  @override
  State<InsertScreen> createState() => _InsertScreenState();
}

class _InsertScreenState extends State<InsertScreen> {
  final _formKey = GlobalKey<FormState>();

  // ตัวแปรสำหรับเก็บค่าจาก Dropdowns
  Brand? _selectedBrand;
  ShirtType? _selectedType;
  ShirtSize? _selectedSize;
  Store? _selectedStore;
  String? _selectedImage;
  final _priceController = TextEditingController();

  // ✅ ปรับปรุงรายการรูปภาพให้ตรงกับที่มีจริง
  final List<String> _shirtImages = [
    "assets/images/s1.png",
    "assets/images/s3.png",
    "assets/images/s5.png",
    "assets/images/polo1.png",
    "assets/images/polo3.png",
    "assets/images/polo5.png",
    "assets/images/y1.png", // แก้ไขจาก y4 เป็น y1
    "assets/images/y6.png",
  ];

  // ✅ เพิ่ม loading state
  bool _isSubmitting = false;
  
  void _submitForm() async {
    if (_formKey.currentState!.validate()) {
      // ✅ เพิ่มการป้องกันการกดซ้ำ
      if (_isSubmitting) return;
      
      setState(() {
        _isSubmitting = true;
      });

      try {
        // ✅ สร้าง path สำหรับรูปด้านหลังให้ถูกต้อง
        String backImagePath = _getBackImagePath(_selectedImage!);
        
        final newShirt = Shirt(
          imagePathFront: _selectedImage!,
          imagePathBack: backImagePath,
          brand: _selectedBrand!,
          type: _selectedType!,
          size: _selectedSize!,
          price: double.parse(_priceController.text),
          store: _selectedStore!,
        );

        // เพิ่มข้อมูลใหม่
        availableShirts.add(newShirt);
        
        // ✅ แสดง success message
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('เพิ่มข้อมูลสำเร็จ!'),
              backgroundColor: Colors.green,
              duration: Duration(seconds: 2),
            ),
          );
          
          // ✅ ใช้ delay เล็กน้อยก่อน pop เพื่อให้ user เห็น message
          await Future.delayed(const Duration(milliseconds: 500));
          Navigator.pop(context);
        }
      } catch (e) {
        // ✅ จัดการ error
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('เกิดข้อผิดพลาด: ${e.toString()}'),
              backgroundColor: Colors.red,
            ),
          );
        }
      } finally {
        // ✅ reset loading state
        if (mounted) {
          setState(() {
            _isSubmitting = false;
          });
        }
      }
    }
  }

  // ✅ ฟังก์ชันสำหรับสร้าง path รูปด้านหลัง
  String _getBackImagePath(String frontPath) {
    // แปลงจาก front path เป็น back path
    if (frontPath.contains('เสื้อโปโล')) return 'assets/images/polo2.png';
    if (frontPath.contains('เสื้อโปโล')) return 'assets/images/polo4.png';
    if (frontPath.contains('เสื้อโปโล')) return 'assets/images/polo6.png';
    if (frontPath.contains('เสื้อแขนสั้น')) return 'assets/images/s2.png';
    if (frontPath.contains('เสื้อแขนสั้น')) return 'assets/images/s4.png';
    if (frontPath.contains('เสื้อแขนสั้น')) return 'assets/images/s6.png';
    if (frontPath.contains('เสื้อแขนยาว')) return 'assets/images/y2.png';
    if (frontPath.contains('เสื้อแขนยาว')) return 'assets/images/y7.png';
    
    // ถ้าไม่เจอ ใช้รูปเดียวกัน
    return frontPath;
  }
  
  @override
  void dispose() {
    _priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("เพิ่มข้อมูลเสื้อ"),
        // ✅ เพิ่มปุ่ม reset form
        actions: [
          TextButton(
            onPressed: _isSubmitting ? null : () {
              setState(() {
                _selectedBrand = null;
                _selectedType = null;
                _selectedSize = null;
                _selectedStore = null;
                _selectedImage = null;
                _priceController.clear();
              });
            },
            child: const Text('ล้าง'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Brand Dropdown
                DropdownButtonFormField<Brand>(
                  value: _selectedBrand,
                  hint: const Text("เลือกแบรนด์"),
                  items: Brand.values.map((brand) {
                    return DropdownMenuItem(
                      value: brand, 
                      child: Text(getEnumDisplayName(brand))
                    );
                  }).toList(),
                  onChanged: _isSubmitting ? null : (value) {
                    setState(() => _selectedBrand = value);
                  },
                  validator: (value) => value == null ? "กรุณาเลือกแบรนด์" : null,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'แบรนด์',
                  ),
                ),
                const SizedBox(height: 16),

                // Type Dropdown
                DropdownButtonFormField<ShirtType>(
                  value: _selectedType,
                  hint: const Text("เลือกประเภท"),
                  items: ShirtType.values.map((type) {
                    return DropdownMenuItem(
                      value: type, 
                      child: Text(getEnumDisplayName(type))
                    );
                  }).toList(),
                  onChanged: _isSubmitting ? null : (value) {
                    setState(() => _selectedType = value);
                  },
                  validator: (value) => value == null ? "กรุณาเลือกประเภท" : null,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'ประเภท',
                  ),
                ),
                const SizedBox(height: 16),

                // Size Dropdown
                DropdownButtonFormField<ShirtSize>(
                  value: _selectedSize,
                  hint: const Text("เลือกไซส์"),
                  items: ShirtSize.values.map((size) {
                    return DropdownMenuItem(
                      value: size, 
                      child: Text(getEnumDisplayName(size))
                    );
                  }).toList(),
                  onChanged: _isSubmitting ? null : (value) {
                    setState(() => _selectedSize = value);
                  },
                  validator: (value) => value == null ? "กรุณาเลือกไซส์" : null,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'ไซส์',
                  ),
                ),
                const SizedBox(height: 16),

                // แสดงขนาดรอบอกเมื่อเลือกไซส์แล้ว
                if (_selectedSize != null)
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.orange.shade50,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.orange.shade200),
                    ),
                    child: Text(
                      "ขนาดรอบอก: ${Shirt(
                        size: _selectedSize!, 
                        brand: Brand.Nike, 
                        imagePathFront: '', 
                        imagePathBack: '', 
                        price: 0, 
                        store: Store.CetOnline, 
                        type: ShirtType.Polo
                      ).chestSizeInches}", 
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                    ),
                  ),
                const SizedBox(height: 16),

                // Price Input
                TextFormField(
                  controller: _priceController,
                  decoration: const InputDecoration(
                    labelText: "ราคา (บาท)",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.attach_money),
                  ),
                  keyboardType: TextInputType.number,
                  enabled: !_isSubmitting,
                  validator: (value) {
                    if (value == null || value.isEmpty) return "กรุณากรอกราคา";
                    final price = double.tryParse(value);
                    if (price == null) return "กรุณากรอกตัวเลขเท่านั้น";
                    if (price <= 0) return "ราคาต้องมากกว่า 0";
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Store Dropdown
                DropdownButtonFormField<Store>(
                  value: _selectedStore,
                  hint: const Text("เลือกร้านค้า"),
                  items: Store.values.map((store) {
                    return DropdownMenuItem(
                      value: store, 
                      child: Text(getEnumDisplayName(store))
                    );
                  }).toList(),
                  onChanged: _isSubmitting ? null : (value) {
                    setState(() => _selectedStore = value);
                  },
                  validator: (value) => value == null ? "กรุณาเลือกร้านค้า" : null,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'ร้านค้า',
                  ),
                ),
                const SizedBox(height: 16),

                // Image Dropdown
                DropdownButtonFormField<String>(
                  value: _selectedImage,
                  hint: const Text("เลือกรูปภาพ"),
                  isExpanded: true, // ✅ ป้องกันการ overflow
                  items: _shirtImages.map((imagePath) {
                    return DropdownMenuItem(
                      value: imagePath,
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: Image.asset(
                              imagePath, 
                              width: 40, 
                              height: 40,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  width: 40,
                                  height: 40,
                                  color: Colors.grey.shade300,
                                  child: const Icon(Icons.error, size: 20),
                                );
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              imagePath.split('/').last.replaceAll('.png', ''),
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 14),
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                  onChanged: _isSubmitting ? null : (value) {
                    setState(() => _selectedImage = value);
                  },
                  validator: (value) => value == null ? "กรุณาเลือกรูปภาพ" : null,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'รูปภาพ',
                  ),
                ),
                
                // แสดง Preview รูปที่เลือก
                if (_selectedImage != null) ...[
                  const SizedBox(height: 16),
                  const Text("ตัวอย่างรูปภาพ:", style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        _selectedImage!,
                        height: 120,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            height: 120,
                            width: 120,
                            color: Colors.grey.shade300,
                            child: const Icon(Icons.error, size: 40),
                          );
                        },
                      ),
                    ),
                  ),
                ],

                const SizedBox(height: 32),

                // Submit Button
                ElevatedButton(
                  onPressed: _isSubmitting ? null : _submitForm,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: Colors.grey.shade400,
                  ),
                  child: _isSubmitting 
                    ? const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          ),
                          SizedBox(width: 12),
                          Text("กำลังเพิ่มข้อมูล..."),
                        ],
                      )
                    : const Text(
                        "เพิ่มข้อมูล", 
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}