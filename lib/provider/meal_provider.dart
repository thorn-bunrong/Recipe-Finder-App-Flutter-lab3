import '../data/model/meal.dart';
import 'api_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final mealsProvider = FutureProvider<List<Meal>>((ref) async {
  final api = ref.read(apiProvider);
  final data = await api.getMeals();
  return data.map((e) => Meal.fromJson(e)).toList();
});
