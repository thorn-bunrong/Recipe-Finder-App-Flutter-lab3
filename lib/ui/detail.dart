import 'package:flutter/material.dart';
import '../data/model/meal.dart';
import '../data/local/favorite_db.dart';

class MealDetailScreen extends StatefulWidget {
  const MealDetailScreen({super.key});

  @override
  _MealDetailScreenState createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  bool isFavorite = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _checkIfFavorite();
  }

  void _checkIfFavorite() async {
    final Meal meal = ModalRoute.of(context)!.settings.arguments as Meal;
    final favorite = await FavoriteDB().get(meal.id);
    if (mounted) setState(() => isFavorite = favorite != null);
  }

  @override
  Widget build(BuildContext context) {
    final Meal meal = ModalRoute.of(context)!.settings.arguments as Meal;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(meal.name),
              background: Hero(
                tag: meal.id,
                child: Image.network(meal.image, fit: BoxFit.cover),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('${meal.category} | ${meal.area}', style: TextStyle(color: Colors.grey[600])),
                  const SizedBox(height: 16),
                  Text('Instructions', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 8),
                  Text(meal.instructions, style: Theme.of(context).textTheme.bodyMedium),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
                    label: Text(isFavorite ? 'Remove from Favorite' : 'Add to Favorite'),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, padding: const EdgeInsets.all(16)),
                    onPressed: () {
                      if (isFavorite) {
                        FavoriteDB().delete(meal.id);
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Removed from favorites!')));
                      } else {
                        FavoriteDB().add(meal);
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Added to favorites!')));
                      }
                      setState(() => isFavorite = !isFavorite);
                    },
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
