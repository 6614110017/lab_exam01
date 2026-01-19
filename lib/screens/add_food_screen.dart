import 'package:flutter/material.dart';
import '../models/food_item.dart';
import '../widgets/animated_button.dart';

class AddFoodScreen extends StatefulWidget {
  const AddFoodScreen({super.key});

  @override
  State<AddFoodScreen> createState() => _AddFoodScreenState();
}

class _AddFoodScreenState extends State<AddFoodScreen> {
  final formKey = GlobalKey<FormState>();

  String name = "";
  String amount = "";
  int calories = 0;
  String mealType = "breakfast"; // ✅ ค่าเริ่มต้น

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("เพิ่มอาหาร")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: ListView(
            children: [
              TextFormField(
                decoration: const InputDecoration(labelText: "ชื่ออาหาร"),
                validator: (v) => v!.isEmpty ? "กรอกชื่ออาหาร" : null,
                onSaved: (v) => name = v!,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: "แคลอรี่"),
                keyboardType: TextInputType.number,
                validator: (v) =>
                    v!.isEmpty || int.tryParse(v) == null ? "กรอกตัวเลข" : null,
                onSaved: (v) => calories = int.parse(v!),
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: "ปริมาณ"),
                validator: (v) => v!.isEmpty ? "กรอกปริมาณ" : null,
                onSaved: (v) => amount = v!,
              ),

              const SizedBox(height: 16),

              // ✅ Dropdown มื้ออาหาร
              DropdownButtonFormField<String>(
                value: mealType,
                decoration: const InputDecoration(labelText: "มื้ออาหาร"),
                items: const [
                  DropdownMenuItem(
                      value: "breakfast", child: Text("☀️ เช้า")),
                  DropdownMenuItem(
                      value: "lunch", child: Text("🍛 เที่ยง")),
                  DropdownMenuItem(
                      value: "dinner", child: Text("🌙 เย็น")),
                  DropdownMenuItem(
                      value: "snack", child: Text("🍪 ว่าง")),
                ],
                onChanged: (v) => mealType = v!,
              ),

              const SizedBox(height: 24),

              AnimatedButton(
                text: "บันทึก",
                onTap: () {
                  if (formKey.currentState!.validate()) {
                    formKey.currentState!.save();

                    // 🔥 DEBUG (ช่วยดูว่าค่ามาจริงไหม)
                    debugPrint(
                        "ADD: $name $calories $mealType");

                    Navigator.pop(
                      context,
                      FoodItem(
                        id: DateTime.now().toString(),
                        name: name,
                        calories: calories,
                        amount: amount,
                        mealType: mealType, // ✅ สำคัญ
                      ),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
