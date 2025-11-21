class DrinkModel {
  final String id;
  final String name;
  final String category;
  final String image;
  final double rating;
  final int calories;
  final int carbs;
  final int fat;
  final List<String> ingredients;
  final List<String> steps;
  final String description;

  DrinkModel({
    required this.id,
    required this.name,
    required this.category,
    required this.image,
    required this.rating,
    required this.calories,
    required this.carbs,
    required this.fat,
    required this.ingredients,
    required this.steps,
    required this.description,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'image': image,
      'rating': rating,
      'calories': calories,
      'carbs': carbs,
      'fat': fat,
      'ingredients': ingredients,
      'steps': steps,
      'description': description,
    };
  }

  factory DrinkModel.fromJson(Map<String, dynamic> json) {
    return DrinkModel(
      id: json['id'],
      name: json['name'],
      category: json['category'],
      image: json['image'],
      rating: json['rating'].toDouble(),
      calories: json['calories'],
      carbs: json['carbs'],
      fat: json['fat'],
      ingredients: List<String>.from(json['ingredients']),
      steps: List<String>.from(json['steps']),
      description: json['description'],
    );
  }
}