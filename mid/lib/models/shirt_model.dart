// lib/models/shirt_model.dart
// ไฟล์นี้ทำหน้าที่กำหนดโครงสร้างข้อมูลทั้งหมดที่เกี่ยวกับ "เสื้อ"

// =======================================================================
//   ส่วนที่ 1: Enums - กำหนดประเภทข้อมูลที่เป็นตัวเลือกตายตัว
// =======================================================================

/// ประเภทของแบรนด์เสื้อ
enum Brand { Uniqlo, Giordano, Adidas, Nike, Polo }

/// ประเภทของชนิดเสื้อ
enum ShirtType { Polo, ShortSleeve, LongSleeve }

/// ประเภทของไซส์เสื้อ
enum ShirtSize { SS, S, M, L, XL, XXL, XXXL }

/// ประเภทของร้านค้า
enum Store { CetCentral, CetMega, CetOnline }

// =======================================================================
//   ส่วนที่ 2: Class - พิมพ์เขียวสำหรับข้อมูลของเสื้อ 1 ตัว
// =======================================================================

class Shirt {
  // --- คุณสมบัติ (Properties) ---
  final String imagePathFront; // Path รูปด้านหน้า
  final String imagePathBack;  // Path รูปด้านหลัง
  final Brand brand;           // ยี่ห้อ
  final ShirtType type;        // ชนิด
  final ShirtSize size;        // ไซส์
  final double price;          // ราคา
  final Store store;           // ร้านค้าที่จำหน่าย

  // --- Constructor ---
  Shirt({
    required this.imagePathFront,
    required this.imagePathBack,
    required this.brand,
    required this.type,
    required this.size,
    required this.price,
    required this.store,
  });

  // --- Getters (ฟังก์ชันสำหรับดึงข้อมูลที่เกี่ยวข้อง) ---

  /// ดึงข้อมูล "ขนาดรอบอก" (หน่วยเป็นนิ้ว) จากไซส์เสื้อ
  String get chestSizeInches {
    switch (size) {
      case ShirtSize.SS:
        return "34 นิ้ว";
      case ShirtSize.S:
        return "36 นิ้ว";
      case ShirtSize.M:
        return "38 นิ้ว";
      case ShirtSize.L:
        return "40 นิ้ว";
      case ShirtSize.XL:
        return "42 นิ้ว";
      case ShirtSize.XXL:
        return "44 นิ้ว";
      case ShirtSize.XXXL:
        return "46 นิ้ว";
      }
  }

  /// ดึงข้อมูล "Path ของโลโก้ร้านค้า"
  String get storeLogoPath {
    switch (store) {
      case Store.CetCentral:
        return "assets/logos/nike.png";
      case Store.CetMega:
        return "assets/logos/nike.png";
      case Store.CetOnline:
        return "assets/logos/nike.png"; // กรณีไม่พบโลโก้
    }
  }
}

// =======================================================================
//   ส่วนที่ 3: Helper Function - ฟังก์ชันช่วยแปลงค่าต่างๆ
// =======================================================================

/// ฟังก์ชันสำหรับแปลงค่า Enum เป็น String ที่สวยงามสำหรับแสดงผล
String getEnumDisplayName(dynamic enumValue) {
  if (enumValue == null) return "";
  
  // แปลงค่า Enum บางตัวเป็นภาษาไทยเพื่อความสวยงาม
  switch (enumValue) {
    case ShirtType.Polo:
      return "เสื้อโปโล";
    case ShirtType.ShortSleeve:
      return "เชิ้ตแขนสั้น";
    case ShirtType.LongSleeve:
      return "เชิ้ตแขนยาว";
    default:
      // สำหรับ Enum อื่นๆ ให้ตัดแค่ชื่อออกมา
      return enumValue.toString().split('.').last;
  }
}

// =======================================================================
//   ส่วนที่ 4: Initial Data - ข้อมูลเริ่มต้นของแอปพลิเคชัน
// =======================================================================

/// รายการข้อมูลเสื้อเริ่มต้นทั้งหมด 8 รายการ
List<Shirt> availableShirts = [
  // --- รายการที่ 1 ---
  Shirt(
    imagePathFront: "assets/images/polo1.png",
    imagePathBack: "assets/images/polo2.png", // ✅ แก้ไขเป็น .jpg
    brand: Brand.Nike,
    type: ShirtType.Polo,
    size: ShirtSize.M,
    price: 500,
    store: Store.CetCentral,
  ),
  
  // --- รายการที่ 2 ---
  Shirt(
    imagePathFront: "assets/images/s1.png",
    imagePathBack: "assets/images/s2.png",
    brand: Brand.Nike,
    type: ShirtType.ShortSleeve,
    size: ShirtSize.L,
    price: 590,
    store: Store.CetMega,
  ),

  // --- รายการที่ 3 ---
  Shirt(
    imagePathFront: "assets/images/y1.png",
    imagePathBack: "assets/images/y2.png",
    brand: Brand.Nike,
    type: ShirtType.LongSleeve,
    size: ShirtSize.XL,
    price: 990,
    store: Store.CetOnline,
  ),
  
  // --- รายการที่ 4 ---
  Shirt(
    imagePathFront: "assets/images/polo3.png",
    imagePathBack: "assets/images/polo4.png",
    brand: Brand.Nike,
    type: ShirtType.Polo,
    size: ShirtSize.S,
    price: 450,
    store: Store.CetCentral,
  ),

  // --- รายการที่ 5 ---
  Shirt(
    imagePathFront: "assets/images/s3.png",
    imagePathBack: "assets/images/s4.png",
    brand: Brand.Nike,
    type: ShirtType.ShortSleeve,
    size: ShirtSize.XXL,
    price: 390,
    store: Store.CetMega,
  ),
  
  // --- รายการที่ 6 ---
  Shirt(
    imagePathFront: "assets/images/y6.png",
    imagePathBack: "assets/images/y7.png",
    brand: Brand.Nike,
    type: ShirtType.LongSleeve,
    size: ShirtSize.M,
    price: 890,
    store: Store.CetOnline,
  ),

  // --- รายการที่ 7 ---
  Shirt(
    imagePathFront: "assets/images/polo5.png",
    imagePathBack: "assets/images/polo6.png",
    brand: Brand.Nike,
    type: ShirtType.Polo,
    size: ShirtSize.L,
    price: 600,
    store: Store.CetCentral,
  ),

  // --- รายการที่ 8 ---
  Shirt(
    imagePathFront: "assets/images/s5.png",
    imagePathBack: "assets/images/s6.png",
    brand: Brand.Nike,
    type: ShirtType.ShortSleeve,
    size: ShirtSize.M,
    price: 450,
    store: Store.CetOnline,
  ),
];