import 'package:flutter/material.dart';
import '../models/clothingmenu.dart';
import 'addform.dart';

class Item extends StatefulWidget {
  const Item({super.key});

  @override
  State<Item> createState() => _ItemState();
}

class _ItemState extends State<Item> {
  final List<ClothingMenu> clothingList = emp;

  // สีพื้นหลังตามประเภทเสื้อผ้า
  final Map<ClothingType, Color> typeColors = {
    ClothingType.dress: const Color(0xFFFFF8E1),     // เหลืองอ่อน
    ClothingType.shirt: const Color(0xFFF1F8E9),     // เขียวอ่อน
    ClothingType.skirt: const Color(0xFFFCE4EC),     // ชมพูอ่อน
    ClothingType.pants: const Color(0xFFEDE7F6),     // ม่วงอ่อน
    ClothingType.jeans: const Color(0xFFE3F2FD),     // ฟ้าอ่อน
    ClothingType.swimsuit: const Color(0xFFFFECB3),  // ส้มอ่อน
    ClothingType.shorts: const Color(0xFFD7CCC8),    // น้ำตาลอ่อน
    ClothingType.overall: const Color(0xFFC8E6C9),   // เขียวมิ้นท์
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("ร้านขายเสื้อผ้าแฟชั่น"),
        backgroundColor: const Color(0xFFE1BEE7),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: clothingList.length,
        itemBuilder: (context, index) {
          final cloth = clothingList[index];
          final bgColor = typeColors[cloth.type] ?? Colors.white;

          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white, width: 2),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 6,
                  offset: Offset(3, 3),
                ),
              ],
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Image.asset(
                    cloth.clothingPic.image,
                    width: 100,
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        cloth.name,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text("ประเภท: ${getThaiLabel(cloth.type)}"),
                      Text("รายละเอียด: ${cloth.detail}"),
                      Text(
                        "ราคา: ${cloth.price} บาท",
                        style: const TextStyle(color: Colors.deepOrange),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),

      // ปุ่ม + เพิ่มสินค้า
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.pinkAccent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddForm()),
          );
          setState(() {}); // รีเฟรชหน้าหลังเพิ่มสินค้า
        },
        child: const Icon(Icons.add, color: Colors.white, size: 30),
      ),
    );
  }
}
