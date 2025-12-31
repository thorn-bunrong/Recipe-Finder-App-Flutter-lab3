class Meal {
  final int id;
  final String name;
  final String image;
  final String category;
  final String area;
  final String instructions;

  Meal({
    required this.id,
    required this.name,
    required this.image,
    required this.category,
    required this.area,
    required this.instructions,
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    return Meal(
      id: int.parse(json['id'] as String),
      name: json['meal'] ?? '',
      image: json['mealThumb'] ?? '',
      category: json['category'] ?? '',
      area: json['area'] ?? '',
      instructions: json['instructions'] ?? '',
    );
  }
}
