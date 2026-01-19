import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/food_provider.dart';

class SummaryScreen extends StatelessWidget {
  const SummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final total = context.watch<FoodProvider>().totalCalories;

    return Scaffold(
      appBar: AppBar(title: const Text("📊 สรุปผล")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("แคลอรี่รวมวันนี้", style: TextStyle(fontSize: 22)),
            const SizedBox(height: 10),
            Text(
              "$total",
              style: const TextStyle(fontSize: 80, fontWeight: FontWeight.bold, color: Colors.orange),
            ),
            const Text("kcal", style: TextStyle(fontSize: 20, color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}