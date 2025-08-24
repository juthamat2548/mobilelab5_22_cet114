import 'package:flutter/material.dart';
import '../models/clothingmenu.dart';

class AddForm extends StatefulWidget {
  const AddForm({super.key});

  @override
  State<AddForm> createState() => _AddFormState();
}

class _AddFormState extends State<AddForm> {
  final _formKey = GlobalKey<FormState>();

  String _name = '';
  String _detail = '';
  int _price = 0;
  ClothingType _clothingType = ClothingType.dress;
  ClothingPic _clothingPic = ClothingPic.item1; // ค่าเริ่มต้น

  void _save() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      emp.add(ClothingMenu(
        name: _name,
        type: _clothingType,
        detail: _detail,
        price: _price,
        clothingPic: _clothingPic,
      ));

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("เพิ่มสินค้าเสื้อผ้า"),
        backgroundColor: const Color.fromARGB(255, 241, 129, 243),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
                // ✅ ชื่อสินค้า
                TextFormField(
                  decoration: const InputDecoration(labelText: "ชื่อสินค้า"),
                  maxLength: 30,
                  onSaved: (value) => _name = value!,
                  validator: (value) =>
                      value == null || value.isEmpty ? "กรอกชื่อสินค้า" : null,
                ),

                // ✅ รายละเอียดสินค้า
                TextFormField(
                  decoration: const InputDecoration(labelText: "รายละเอียด"),
                  maxLength: 100,
                  onSaved: (value) => _detail = value!,
                ),

                // ✅ ราคา
                TextFormField(
                  decoration: const InputDecoration(labelText: "ราคา"),
                  keyboardType: TextInputType.number,
                  onSaved: (value) => _price = int.tryParse(value!) ?? 0,
                  validator: (value) =>
                      value == null || value.isEmpty ? "กรอกราคา" : null,
                ),

                const SizedBox(height: 16),

                // ✅ Dropdown ประเภทเสื้อผ้า
                DropdownButtonFormField<ClothingType>(
                  value: _clothingType,
                  decoration: const InputDecoration(labelText: "ประเภทเสื้อผ้า"),
                  items: ClothingType.values.map((type) {
                    return DropdownMenuItem(
                      value: type,
                      child: Text(getThaiLabel(type)),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _clothingType = value!;
                    });
                  },
                ),

                const SizedBox(height: 16),

                // ✅ Dropdown เลือกรูปสินค้า
                DropdownButtonFormField<ClothingPic>(
                  value: _clothingPic,
                  decoration: const InputDecoration(labelText: "เลือกรูปสินค้า"),
                  items: ClothingPic.values.map((pic) {
                    return DropdownMenuItem(
                      value: pic,
                      child: Row(
                        children: [
                          Text(pic.name), // ชื่อสินค้า
                          const SizedBox(width: 10),
                          Image.asset(
                            pic.image,
                            width: 40,
                            height: 40,
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _clothingPic = value!;
                    });
                  },
                ),

                const SizedBox(height: 20),

                // ✅ ปุ่มบันทึก
                ElevatedButton(
                  onPressed: _save,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 216, 142, 245),
                    foregroundColor: Colors.white,
                  ),
                  child: const Text("บันทึกสินค้า"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
