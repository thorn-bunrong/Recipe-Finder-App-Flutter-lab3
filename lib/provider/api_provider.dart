import 'package:flutter/material.dart';
import '../data/api/meal_api.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:recipe_finder/data/api/meal_api.dart';

// ... rest of your api_provider.dart code

final apiProvider = Provider((ref) => MealApi());
