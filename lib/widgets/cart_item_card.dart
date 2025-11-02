import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/cart_item.dart';
import '../controllers/cart_controller.dart';

class CartItemCard extends StatelessWidget {
  final CartItem cartItem;

  const CartItemCard({
    Key? key,
    required this.cartItem,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            // Icon/Color
            Container(
              height: 70,
              width: 70,
              decoration: BoxDecoration(
                gradient: _getGradientByType(cartItem.ingredient.ingredientType),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: Text(
                  _getIconForType(cartItem.ingredient.ingredientType),
                  style: const TextStyle(fontSize: 32),
                ),
              ),
            ),
            const SizedBox(width: 12),
            // Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    cartItem.ingredient.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2C3E50),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    cartItem.ingredient.ingredientType,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 6),
                  // Text(
                  //   '\$${cartItem.pricePerUnit.toStringAsFixed(2)} each',
                  //   style: const TextStyle(
                  //     fontSize: 13,
                  //     fontWeight: FontWeight.w600,
                  //     color: Color(0xFF667EEA),
                  //   ),
                  // ),
                ],
              ),
            ),
            // Quantity & Price
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // Total price
                // Text(
                //   '\$${cartItem.getTotalPrice().toStringAsFixed(2)}',
                //   style: const TextStyle(
                //     fontSize: 16,
                //     fontWeight: FontWeight.bold,
                //     color: Color(0xFF667EEA),
                //   ),
                // ),
                const SizedBox(height: 8),
                // Quantity controls
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      InkWell(
                        onTap: () {
                          if (cartItem.quantity > 1) {
                            context.read<CartController>().updateQuantity(
                              cartItem.ingredient.id,
                              cartItem.quantity - 1,
                            );
                          }
                        },
                        child: const Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          child: Icon(Icons.remove, size: 16),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Text(
                          cartItem.quantity.toString(),
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          context.read<CartController>().updateQuantity(
                            cartItem.ingredient.id,
                            cartItem.quantity + 1,
                          );
                        },
                        child: const Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          child: Icon(Icons.add, size: 16),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(width: 8),
            // Delete button
            InkWell(
              onTap: () {
                context.read<CartController>().removeFromCart(
                  cartItem.ingredient.id,
                );
              },
              child: const Padding(
                padding: EdgeInsets.all(4),
                child: Icon(
                  Icons.close,
                  size: 20,
                  color: Color(0xFFFF6B6B),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  LinearGradient _getGradientByType(String type) {
    final typeLower = type.toLowerCase();
    if (typeLower.contains('fruit')) {
      return const LinearGradient(
        colors: [Color(0xFFFF6B6B), Color(0xFFFFA06B)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
    } else if (typeLower.contains('protein') || typeLower.contains('meat')) {
      return const LinearGradient(
        colors: [Color(0xFFD4A574), Color(0xFF8B4513)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
    } else if (typeLower.contains('spice')) {
      return const LinearGradient(
        colors: [Color(0xFFFF9F43), Color(0xFFFFB648)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
    } else if (typeLower.contains('dairy')) {
      return const LinearGradient(
        colors: [Color(0xFFFFE5E5), Color(0xFFFFCCCC)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
    } else if (typeLower.contains('grain') || typeLower.contains('lentil')) {
      return const LinearGradient(
        colors: [Color(0xFFC4A747), Color(0xFF9B7E5C)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
    }
    return const LinearGradient(
      colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );
  }

  String _getIconForType(String type) {
    final typeLower = type.toLowerCase();
    if (typeLower.contains('fruit')) return '🍎';
    if (typeLower.contains('vegetable')) return '🥕';
    if (typeLower.contains('protein') || typeLower.contains('meat'))
      return '🍗';
    if (typeLower.contains('spice')) return '🌶️';
    if (typeLower.contains('dairy')) return '🥛';
    if (typeLower.contains('grain') || typeLower.contains('lentil'))
      return '🌾';
    if (typeLower.contains('nut')) return '🥜';
    return '🥘';
  }
}
