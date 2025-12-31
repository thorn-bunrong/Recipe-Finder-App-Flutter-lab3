import 'package:flutter/material.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView(
                children: [
                  _buildPage(
                    title: 'Discover Thousands of Recipes',
                    subtitle: 'Find meals from all over the world with easy instructions.',
                    image: 'https://images.unsplash.com/photo-1504674900247-0877df9cc836',
                    textTheme: textTheme,
                  ),
                  _buildPage(
                    title: 'Save Your Favorites',
                    subtitle: 'Bookmark your favorite meals and cook them later.',
                    image: 'https://images.unsplash.com/photo-1512058564366-c9e3b34a6d77',
                    textTheme: textTheme,
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  backgroundColor: Colors.orange,
                ),
                onPressed: () => Navigator.pushReplacementNamed(context, '/main'),
                child: const Text('Start Cooking'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPage({
    required String title,
    required String subtitle,
    required String image,
    required TextTheme textTheme,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.network(image, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            title,
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          Text(subtitle, style: textTheme.bodyMedium, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
