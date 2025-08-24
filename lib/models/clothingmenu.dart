// ✅ Enum ชนิดเสื้อผ้า
enum ClothingType {
  dress,     // ชุดเดรส
  shirt,     // เสื้อ
  skirt,     // กระโปรง
  pants,     // กางเกงขายาว
  jeans,     // กางเกงยีนส์
  swimsuit,  // ชุดว่ายน้ำ
  shorts,    // กางเกงขาสั้น
  overall,   // ชุดเอี้ยม
}

// ✅ แปลงเป็นชื่อไทยเพื่อแสดงใน UI
String getThaiLabel(ClothingType type) {
  switch (type) {
    case ClothingType.dress:
      return "ชุดเดรส";
    case ClothingType.shirt:
      return "เสื้อ";
    case ClothingType.skirt:
      return "กระโปรง";
    case ClothingType.pants:
      return "กางเกงขายาว";
    case ClothingType.jeans:
      return "กางเกงยีนส์";
    case ClothingType.swimsuit:
      return "ชุดว่ายน้ำ";
    case ClothingType.shorts:
      return "กางเกงขาสั้น";
    case ClothingType.overall:
      return "ชุดเอี้ยม";
  }
}

// ✅ Enum รูปภาพเสื้อผ้า (เดิม 12 ไฟล์ + เพิ่มสำหรับ category ใหม่ได้)
enum ClothingPic {
  item1(name: "ชุดเดรสชมพูซีทรู", image: "assets/images/1.png"),
  item2(name: "ชุดเดรสคอร์เซ็ตน้ำตาล-ขาว", image: "assets/images/2.png"),
  item3(name: "เสื้อยืดแฟชั่นเขียวพิมพ์ลาย", image: "assets/images/3.png"),
  item4(name: "เสื้อสายเดี่ยวสก็อตสายผูก", image: "assets/images/4.png"),
  item13(name: "ท็อปเสื้อกล้ามคมิโซล", image: "assets/images/13.png"),
  item5(name: "กางเกงขายาวลายริ้วฟ้า", image: "assets/images/5.png"),
  item6(name: "กางเกงขายาวดำ", image: "assets/images/6.png"),
  item7(name: "กระโปรงสั้นลูกไม้ขาว", image: "assets/images/7.png"),
  item8(name: "กระโปรงสั้นสีน้ำตาลโบว์", image: "assets/images/8.png"),
  item9(name: "กระโปรงยาวระบายครีม", image: "assets/images/9.png"),
  item10(name: "กางเกงยีนส์ชมพูลายดาว", image: "assets/images/10.png"),
  item11(name: "กางเกงยีนส์ดำเอวสูง", image: "assets/images/11.png"),
  item12(name: "กางเกงยีนส์เทาแต่งขาด", image: "assets/images/12.png"),
  item22(name: "ชุดเอี้ยมขาสั้นลายโบว์", image: "assets/images/22.png"),
  item24(name: "ชุดเอี้ยมขายาวลายกุหลาบ", image: "assets/images/24.png"),
  item30(name: "ขาสั้นยีนส์ลายดาว", image: "assets/images/30.png"),
  item33(name: "กางเกงกระโปรงสีเบจเรียบหรู", image: "assets/images/33.png"),
  item29(name: "ชุดว่ายน้ำเซ็กซี่น่ารัก", image: "assets/images/29.png"),
  item26(name: "Cherry Love", image: "assets/images/26.png"),
  ;

  const ClothingPic({required this.name, required this.image});
  final String name;
  final String image;
}

// ✅ คลาสเสื้อผ้า
class ClothingMenu {
  final String name;         
  final ClothingType type;   
  final String detail;       
  final int price;           
  final ClothingPic clothingPic;

  ClothingMenu({
    required this.name,
    required this.type,
    required this.detail,
    required this.price,
    required this.clothingPic,
  });
}

// ✅ ตัวอย่างข้อมูลสินค้า (ยังใช้ 12 เดิมไว้ก่อน)
List<ClothingMenu> emp = [
  ClothingMenu(
    name: "ชุดเดรสชมพูซีทรู",
    type: ClothingType.dress,
    detail: "เดรสชมพู แขนซีทรู ใส่ออกงานหรือปาร์ตี้",
    price: 350,
    clothingPic: ClothingPic.item1,
  ),
  ClothingMenu(
    name: "ชุดเดรสคอร์เซ็ตน้ำตาล-ขาว",
    type: ClothingType.dress,
    detail: "เดรสสายเดี่ยว กระโปรงบาน คอร์เซ็ตผูกหน้า",
    price: 450,
    clothingPic: ClothingPic.item2,
  ),
  ClothingMenu(
    name: "เสื้อยืดแฟชั่นเขียวพิมพ์ลาย",
    type: ClothingType.shirt,
    detail: "เสื้อคอตตอน ทรงไขว้ แขนแร็กแลน",
    price: 190,
    clothingPic: ClothingPic.item3,
  ),
  ClothingMenu(
    name: "เสื้อสายเดี่ยวสก็อตสายผูก",
    type: ClothingType.shirt,
    detail: "เสื้อแขนสายผูก ลายสก็อต แฟชั่นเกาหลี",
    price: 220,
    clothingPic: ClothingPic.item4,
  ),
  ClothingMenu(
    name: "ท็อปเสื้อกล้ามคมิโซล",
    type: ClothingType.shirt,
    detail: "ลายดอกไม้ สายเดี่ยว โบโฮ",
    price: 120,
    clothingPic: ClothingPic.item13,
  ),
  ClothingMenu(
    name: "กางเกงขายาวลายริ้วฟ้า",
    type: ClothingType.pants,
    detail: "กางเกงขายาวสบายๆ เอวยางยืด ลายริ้วฟ้า",
    price: 250,
    clothingPic: ClothingPic.item5,
  ),
  ClothingMenu(
    name: "กางเกงขายาวดำ",
    type: ClothingType.pants,
    detail: "กางเกงผ้า สีดำ เรียบหรู",
    price: 320,
    clothingPic: ClothingPic.item6,
  ),
  ClothingMenu(
    name: "กระโปรงสั้นลูกไม้ขาว",
    type: ClothingType.skirt,
    detail: "กระโปรงลูกไม้สั้น ดีไซน์เก๋",
    price: 390,
    clothingPic: ClothingPic.item7,
  ),
  ClothingMenu(
    name: "กระโปรงสั้นสีน้ำตาลโบว์",
    type: ClothingType.skirt,
    detail: "กระโปรงสั้นน้ำตาล ระบายซ้อน",
    price: 420,
    clothingPic: ClothingPic.item8,
  ),
  ClothingMenu(
    name: "กระโปรงยาวระบายครีม",
    type: ClothingType.skirt,
    detail: "กระโปรงยาว สีครีม ระบายชั้น",
    price: 590,
    clothingPic: ClothingPic.item9,
  ),
  ClothingMenu(
    name: "กางเกงยีนส์ชมพูลายดาว",
    type: ClothingType.jeans,
    detail: "ยีนส์ชมพู ปักลายดาว เอวสูง",
    price: 690,
    clothingPic: ClothingPic.item10,
  ),
  ClothingMenu(
    name: "กางเกงยีนส์ดำเอวสูง",
    type: ClothingType.jeans,
    detail: "ยีนส์สีดำ เอวสูง ขากว้าง",
    price: 450,
    clothingPic: ClothingPic.item11,
  ),
  ClothingMenu(
    name: "กางเกงยีนส์เทาแต่งขาด",
    type: ClothingType.jeans,
    detail: "ยีนส์เทา แต่งขาด ดีไซน์วินเทจ",
    price: 420,
    clothingPic: ClothingPic.item12,
  ),
  ClothingMenu(
    name: "ชุดเอี้ยมขาสั้นลายโบว์",
    type: ClothingType.overall,
    detail: "เรียบง่าย เอวสูง ลายโบว์",
    price: 220,
    clothingPic: ClothingPic.item22,
  ),
  ClothingMenu(
    name: "ชุดเอี้ยมขายาวลายกุหลาบ",
    type: ClothingType.overall,
    detail: "เรียบง่าย ลายกุหลาบ โบโฮ",
    price: 320,
    clothingPic: ClothingPic.item24,
  ),
  ClothingMenu(
    name: "ขาสั้นยีนส์ลายดาว",
    type: ClothingType.shorts,
    detail: "เรียบง่าย ลายดาว เบอร์มิวดา",
    price: 100,
    clothingPic: ClothingPic.item30,
  ),
  ClothingMenu(
    name: "กางเกงกระโปรงสีเบจเรียบหรู",
    type: ClothingType.shorts,
    detail: "เรียบหรู",
    price: 150,
    clothingPic: ClothingPic.item33,
  ),
  ClothingMenu(
    name: "ชุดว่ายน้ำเซ็กซี่น่ารัก",
    type: ClothingType.swimsuit,
    detail: "เซ็กซี่  ผูกโบว์ คล้องคอ",
    price: 225,
    clothingPic: ClothingPic.item29,
  ),
  ClothingMenu(
    name: "Cherry Love",
    type: ClothingType.swimsuit,
    detail: "เซ็กซี่ ลายผลไม้ ทรงไขว้",
    price: 250,
    clothingPic: ClothingPic.item26,
  ),
];
