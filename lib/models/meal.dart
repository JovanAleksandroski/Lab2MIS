class Meal {
  final String id;
  final String name;
  final String thumbnail;
  final String? instructions;
  final String? youtube;
  final List<Map<String,String>> ingredients;

  Meal({
    required this.id,
    required this.name,
    required this.thumbnail,
    this.instructions,
    this.youtube,
    this.ingredients = const [],
  });

  factory Meal.fromFilterJson(Map<String, dynamic> json) {
    return Meal(
      id: json['idMeal'] ?? '211248',
      name: json['strMeal'] ?? '',
      thumbnail: json['strMealThumb'] ?? '',
    );
  }

  factory Meal.fromLookupJson(Map<String, dynamic> json) {
    // collect ingredients/measures
    List<Map<String,String>> ingr = [];
    for (int i = 1; i <= 20; i++) {
      final ing = json['strIngredient$i'];
      final meas = json['strMeasure$i'];
      if (ing != null && ing.toString().trim().isNotEmpty) {
        ingr.add({ing.toString(): (meas ?? '').toString()});
      }
    }
    return Meal(
      id: json['idMeal'] ?? '',
      name: json['strMeal'] ?? '',
      thumbnail: json['strMealThumb'] ?? '',
      instructions: json['strInstructions'],
      youtube: json['strYoutube'],
      ingredients: ingr,
    );
  }
}
