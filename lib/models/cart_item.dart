import 'ingredient.dart';

class CartItem {
  final Ingredient ingredient;
  int quantity;
  double pricePerUnit;

  CartItem({
    required this.ingredient,
    this.quantity = 1,
    this.pricePerUnit = 5.99, // Default price
  });

  double getTotalPrice() {
    return pricePerUnit * quantity;
  }

  CartItem copyWith({
    Ingredient? ingredient,
    int? quantity,
    double? pricePerUnit,
  }) {
    return CartItem(
      ingredient: ingredient ?? this.ingredient,
      quantity: quantity ?? this.quantity,
      pricePerUnit: pricePerUnit ?? this.pricePerUnit,
    );
  }
}
