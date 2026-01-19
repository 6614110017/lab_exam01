import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/food_provider.dart';
import '../providers/theme_provider.dart'; // เช็คให้มั่นใจว่า path ถูกต้องตามโครงสร้างไฟล์
import '../widgets/meal_card.dart';
import 'add_food_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // ใช้ watch เพื่อติดตามการเปลี่ยนแปลงของข้อมูลอาหาร
    final foodProvider = context.watch<FoodProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("🍱 บันทึกอาหาร"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.brightness_6),
            // แก้ไขจุดนี้: เรียกใช้ toggleTheme จาก ThemeProvider
            onPressed: () => context.read<ThemeProvider>().toggleTheme(),
          )
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.add),
        label: const Text("เพิ่มอาหาร"),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddFoodScreen()),
          );
          if (result != null) {
            context.read<FoodProvider>().addFood(result);
          }
        },
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: Theme.of(context).brightness == Brightness.dark 
                ? [const Color(0xFF1E1E1E), const Color(0xFF2C2C2C)]
                : [Colors.orange.shade50, Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: const [
            MealCard(title: "☀️ เช้า", type: "breakfast"),
            MealCard(title: "🍛 เที่ยง", type: "lunch"),
            MealCard(title: "🌙 เย็น", type: "dinner"),
            MealCard(title: "🍪 ว่าง", type: "snack"),
          ],
        ),
      ),
    );
  }
}