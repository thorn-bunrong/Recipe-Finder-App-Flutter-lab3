import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/local/favorite_db.dart';
import '../data/model/meal.dart';

class FavoriteNotifier extends StateNotifier<List<Meal>> {
  FavoriteNotifier() : super([]) {
    load();
  }

  Future<void> load() async {
    final dbItems = await FavoriteDB().getAll();
    state = dbItems
        .map((item) => Meal(
              id: item['id'] as int,
              name: item['name'] as String,
              image: item['image'] as String,
              category: item['category'] as String,
              area: item['area'] as String,
              instructions: item['instructions'] as String,
            ))
        .toList();
  }

  Future<void> add(Meal meal) async {
    await FavoriteDB().add(meal);
    if (!state.any((element) => element.id == meal.id)) {
      state = [...state, meal];
    }
  }

  Future<void> remove(int mealId) async {
    await FavoriteDB().delete(mealId);
    state = state.where((meal) => meal.id != mealId).toList();
  }
}

final favoriteProvider =
    StateNotifierProvider<FavoriteNotifier, List<Meal>>((ref) {
  return FavoriteNotifier();
});
