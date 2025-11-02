import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/ingredient.dart';
import '../controllers/cart_controller.dart';

class IngredientCard extends StatefulWidget {
  final Ingredient ingredient;
  final VoidCallback? onTap;

  const IngredientCard({
    Key? key,
    required this.ingredient,
    this.onTap,
  }) : super(key: key);

  @override
  State<IngredientCard> createState() => _IngredientCardState();
}

class _IngredientCardState extends State<IngredientCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  bool _isAdded = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _addToCart() {
    context.read<CartController>().addToCart(widget.ingredient);
    _animationController.forward().then((_) {
      _animationController.reverse();
    });

    setState(() => _isAdded = true);
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() => _isAdded = false);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isInCart =
    context.watch<CartController>().isInCart(widget.ingredient.id);

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Material(
          color: Colors.white,
          child: InkWell(
            onTap: widget.onTap,
            child: Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Ingredient Icon/Color
                      Container(
                        height: 80,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          gradient: _getGradientByType(
                              widget.ingredient.ingredientType),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(
                          child: Text(
                            _getIconForType(widget.ingredient.ingredientType),
                            style: const TextStyle(fontSize: 40),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      // Ingredient Name
                      Text(
                        widget.ingredient.name.length > 15
                            ? '${widget.ingredient.name.substring(0, 15)}...'
                            : widget.ingredient.name,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2C3E50),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      // Ingredient Type
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF667EEA).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          widget.ingredient.ingredientType.length > 12
                              ? '${widget.ingredient.ingredientType.substring(0, 12)}...'
                              : widget.ingredient.ingredientType,
                          style: const TextStyle(
                            fontSize: 11,
                            color: Color(0xFF667EEA),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Calories
                      Row(
                        children: [
                          Icon(
                            Icons.local_fire_department,
                            size: 14,
                            color: Colors.orange,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${widget.ingredient.caloriesPerGram} cal/g',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      // Add to Cart Button
                      SizedBox(
                        width: double.infinity,
                        height: 40,
                        child: ElevatedButton(
                          onPressed: _addToCart,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isInCart
                                ? const Color(0xFF27AE60)
                                : const Color(0xFF667EEA),
                            elevation: 4,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: ScaleTransition(
                            scale: Tween<double>(begin: 1.0, end: 1.2)
                                .animate(
                              CurvedAnimation(
                                parent: _animationController,
                                curve: Curves.elasticOut,
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  isInCart ? Icons.check : Icons.add_shopping_cart,
                                  size: 18,
                                  color: Colors.white,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  isInCart ? 'In Cart' : 'Add',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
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
