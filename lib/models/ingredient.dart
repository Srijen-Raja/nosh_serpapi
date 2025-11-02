class Ingredient {
  final String id;
  final String name;
  final String ingredientType;
  final String brand;
  final String caloriesPerGram;
  final String displayUnit;
  final String cup;
  final String grams;
  final String searchKeywords;

  Ingredient({
    required this.id,
    required this.name,
    required this.ingredientType,
    required this.brand,
    required this.caloriesPerGram,
    required this.displayUnit,
    required this.cup,
    required this.grams,
    required this.searchKeywords,
  });

  factory Ingredient.fromJson(Map<String, dynamic> json) {
    return Ingredient(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      ingredientType: json['ingredientType'] ?? 'Unknown',
      brand: json['brand'] ?? '',
      caloriesPerGram: json['caloriesPerGram'] ?? '0',
      displayUnit: json['displayUnit'] ?? '',
      cup: json['cup'] ?? '',
      grams: json['grams'] ?? '',
      searchKeywords: json['searchKeywords'] ?? '',
    );
  }

  @override
  String toString() => name;
}
