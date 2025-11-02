import 'package:flutter/material.dart';
import '../models/cart_item.dart';
import '../models/ingredient.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class CartController extends ChangeNotifier {
  final List<CartItem> _cartItems = [];

  List<CartItem> get cartItems => _cartItems;

  int get itemCount => _cartItems.length;

  int get totalQuantity {
    return _cartItems.fold(0, (sum, item) => sum + item.quantity);
  }

  double get totalPrice {
    return _cartItems.fold(0.0, (sum, item) => sum + item.getTotalPrice());
  }

  void addToCart(Ingredient ingredient) {
    // Check if item already exists
    final existingIndex = _cartItems
        .indexWhere((item) => item.ingredient.id == ingredient.id);

    if (existingIndex >= 0) {
      // Increment quantity if item exists
      _cartItems[existingIndex].quantity++;
    } else {
      // Add new item if it doesn't exist
      _cartItems.add(CartItem(ingredient: ingredient));
    }
    notifyListeners();
  }

  void removeFromCart(String ingredientId) {
    _cartItems.removeWhere((item) => item.ingredient.id == ingredientId);
    notifyListeners();
  }

  Future<String> checkout()async{
    String link = "https://www.walmart.com/affil/cart/addToCart?items=";
    for(int i=0; i<_cartItems.length;i++){
      link += await getWalmartCartLink(_cartItems[i].ingredient.name, _cartItems[i].quantity);
    }
    return link;
  }

  Future<String> getWalmartCartLink(String query, int Quantity) async {
    final url = Uri.https('serpapi.com', '/search', {
      'api_key': "56efc65c99ec5c55439737bd3429ce9457c798fb7546bc161dfefcf12854a31f",
      'engine': 'walmart',
      'query': query,
      'sort': 'best_match',
      'filter': 'stock:in-stock',
    });
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      final products = data['organic_results'] ?? [];
      String itemIds = "";
      for (var product in products) {
        if (product.containsKey('us_item_id')) {
          itemIds= product['us_item_id'].toString();
          break;
        }
      }
      String item = itemIds + "_" + Quantity.toString() + ",";
      return item;
    } else {
      throw Exception('Failed to fetch Walmart products');
      return "";
    }
  }


  void updateQuantity(String ingredientId, int newQuantity) {
    if (newQuantity <= 0) {
      removeFromCart(ingredientId);
      return;
    }

    final itemIndex =
    _cartItems.indexWhere((item) => item.ingredient.id == ingredientId);

    if (itemIndex >= 0) {
      _cartItems[itemIndex].quantity = newQuantity;
      notifyListeners();
    }
  }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }

  CartItem? getCartItem(String ingredientId) {
    try {
      return _cartItems.firstWhere(
              (item) => item.ingredient.id == ingredientId);
    } catch (e) {
      return null;
    }
  }

  bool isInCart(String ingredientId) {
    return _cartItems.any((item) => item.ingredient.id == ingredientId);
  }
}
