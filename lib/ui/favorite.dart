import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../provider/favorite_provider.dart';
import '../data/model/meal.dart';

class FavoriteScreen extends ConsumerWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorites = ref.watch(favoriteProvider);

    void _removeItem(Meal meal) {
      ref.read(favoriteProvider.notifier).remove(meal.id);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${meal.name} removed from favorites'),
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () {
              ref.read(favoriteProvider.notifier).add(meal);
            },
          ),
        ),
      );
    }

    if (favorites.isEmpty) {
      return const Center(
        child: Text(
          'No favorites yet!',
          style: TextStyle(fontSize: 18, color: Colors.grey),
        ),
      );
    }

    return ListView.builder(
      itemCount: favorites.length,
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      itemBuilder: (context, index) {
        final meal = favorites[index];
        return ListTile(
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(8.0),
            child: Image.network(
              meal.image,
              width: 70,
              height: 70,
              fit: BoxFit.cover,
            ),
          ),
          title: Text(meal.name, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text(meal.category),
          trailing: IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.red),
            onPressed: () => _removeItem(meal),
          ),
          onTap: () {
            Navigator.pushNamed(context, '/detail', arguments: meal);
          },
        );
      },
    );
  }
}
