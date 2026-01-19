import 'package:flutter/material.dart';
import '../models/food_item.dart';

class FoodProvider extends ChangeNotifier {
  final List<FoodItem> _foods = [];

  List<FoodItem> get foods => _foods;

  int get totalCalories =>
      _foods.fold(0, (sum, item) => sum + item.calories);

  void addFood(FoodItem food) {
    _foods.add(food);
    notifyListeners();
  }

  void removeFood(String id) {
    _foods.removeWhere((item) => item.id == id);
    notifyListeners();
  }
}