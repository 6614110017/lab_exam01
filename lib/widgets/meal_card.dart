import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/food_provider.dart';
import 'glass_card.dart';

class MealCard extends StatelessWidget {
  final String title;
  final String type;

  const MealCard({super.key, required this.title, required this.type});

  @override
  Widget build(BuildContext context) {
    final foodProvider = context.watch<FoodProvider>();
    final mealFoods = foodProvider.foods.where((f) => f.mealType == type).toList();
    final totalCals = mealFoods.fold(0, (sum, item) => sum + item.calories);

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: GlassCard(
        height: null, // ปล่อยให้ขยายตามเนื้อหา
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.orange)),
                Text("$totalCals kcal", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ],
            ),
            const Divider(color: Colors.grey),
            if (mealFoods.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 8),
                child: Text("ยังไม่มีข้อมูล", style: TextStyle(color: Colors.grey)),
              ),
            ...mealFoods.map((food) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(food.name),
                  subtitle: Text("${food.amount} • ${food.calories} kcal"),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline, color: Colors.red),
                    onPressed: () => foodProvider.removeFood(food.id),
                  ),
                )),
          ],
        ),
      ),
    );
  }
}