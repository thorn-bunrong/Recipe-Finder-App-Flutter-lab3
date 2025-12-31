import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../provider/meal_provider.dart';

class ExploreScreen extends ConsumerStatefulWidget {
  const ExploreScreen({super.key});

  @override
  _ExploreScreenState createState() => _ExploreScreenState();
}

class _ExploreScreenState extends ConsumerState<ExploreScreen> {
  final TextEditingController _searchController = TextEditingController();
  String selectedCategory = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final meals = ref.watch(mealsProvider);

    return meals.when(
      data: (list) {
        final searchFilter = list.where((m) => m.name.toLowerCase().contains(_searchController.text.toLowerCase()));
        final categoryFilter = selectedCategory.isEmpty ? searchFilter : searchFilter.where((m) => m.category == selectedCategory);
        final filtered = categoryFilter.toList();

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Search recipes...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.grey[200],
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                ),
                onChanged: (_) {
                  setState(() {
                    selectedCategory = '';
                  });
                },
              ),
            ),
            Wrap(
              spacing: 8.0,
              children: ['', 'Beef', 'Chicken', 'Dessert']
                  .map((c) => ChoiceChip(
                        label: Text(c.isEmpty ? 'All' : c),
                        selected: selectedCategory == c,
                        onSelected: (_) {
                          setState(() {
                            _searchController.clear();
                            selectedCategory = c;
                          });
                        },
                      ))
                  .toList(),
            ),
            Expanded(
              child: filtered.isEmpty
                  ? const Center(child: Text('No recipes found.'))
                  : ListView.builder(
                      itemCount: filtered.length,
                      padding: const EdgeInsets.all(16),
                      itemBuilder: (_, i) {
                        final meal = filtered[i];
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                          elevation: 3,
                          child: ListTile(
                            leading: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.network(meal.image, width: 70, height: 70, fit: BoxFit.cover),
                            ),
                            title: Text(meal.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                            subtitle: Text(meal.category),
                            onTap: () => Navigator.pushNamed(context, '/detail', arguments: meal),
                          ),
                        );
                      },
                    ),
            ),
          ],
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, stack) => Center(child: Text('Error: $err')),
    );
  }
}
