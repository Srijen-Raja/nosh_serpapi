import 'ingredient.dart';

class CartItem {
  final Ingredient ingredient;
  int quantity;

  CartItem({
    required this.ingredient,
    this.quantity = 1,
  });


  CartItem copyWith({
    Ingredient? ingredient,
    int? quantity,
    double? pricePerUnit,
  }) {
    return CartItem(
      ingredient: ingredient ?? this.ingredient,
      quantity: quantity ?? this.quantity,
    );
  }
}
