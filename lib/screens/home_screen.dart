import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../models/ingredient.dart';
import '../controllers/cart_controller.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/ingredient_card.dart';
import 'cart_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Ingredient> _allIngredients = [];
  List<Ingredient> _filteredIngredients = [];
  bool _isLoading = true;
  final TextEditingController _searchController = TextEditingController();
  String _selectedType = 'All';
  List<String> _ingredientTypes = ['All'];

  @override
  void initState() {
    super.initState();
    _loadIngredients();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadIngredients() async {
    try {
      final String jsonString = await rootBundle
          .loadString('assets/ingredients_table_json.json');
      final List<dynamic> jsonData = json.decode(jsonString);

      final ingredients = jsonData
          .map((json) => Ingredient.fromJson(json))
          .toList();

      // Get unique ingredient types
      final types = {'All'};
      for (var ingredient in ingredients) {
        types.add(ingredient.ingredientType);
      }

      setState(() {
        _allIngredients = ingredients;
        _filteredIngredients = ingredients;
        _ingredientTypes = types.toList();
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error loading ingredients: $e')),
      );
    }
  }

  void _filterIngredients() {
    String query = _searchController.text.toLowerCase();

    setState(() {
      _filteredIngredients = _allIngredients.where((ingredient) {
        final matchesSearch = ingredient.name.toLowerCase().contains(query) ||
            ingredient.searchKeywords.toLowerCase().contains(query);
        final matchesType = _selectedType == 'All' ||
            ingredient.ingredientType == _selectedType;
        return matchesSearch && matchesType;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: CustomAppBar(
        title: 'Ingredients',
        onCartPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const CartScreen()),
          );
        },
      ),
      body: Column(
        children: [
          // Search Bar
          Container(
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: TextField(
              controller: _searchController,
              onChanged: (_) => _filterIngredients(),
              decoration: InputDecoration(
                hintText: 'Search ingredients...',
                prefixIcon: const Icon(Icons.search,
                    color: Color(0xFF667EEA)),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                  icon: const Icon(Icons.clear, color: Colors.grey),
                  onPressed: () {
                    _searchController.clear();
                    _filterIngredients();
                  },
                )
                    : null,
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
              ),
            ),
          ),
          // Type Filter Chips
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _ingredientTypes.length,
              itemBuilder: (context, index) {
                final type = _ingredientTypes[index];
                final isSelected = type == _selectedType;

                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(type),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() => _selectedType = type);
                      _filterIngredients();
                    },
                    selectedColor: const Color(0xFF667EEA),
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : Colors.black87,
                      fontWeight: isSelected
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                    backgroundColor: Colors.grey,
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          // Results Counter
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              '${_filteredIngredients.length} ingredients found',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(height: 12),
          // Ingredients Grid
          Expanded(
            child: _isLoading
                ? const Center(
              child: CircularProgressIndicator(
                color: Color(0xFF667EEA),
              ),
            )
                : _filteredIngredients.isEmpty
                ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.search_off,
                    size: 64,
                    color: Colors.grey,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No ingredients found',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            )
                : GridView.builder(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,
              ),
              gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.75,
              ),
              itemCount: _filteredIngredients.length,
              itemBuilder: (context, index) {
                return IngredientCard(
                  ingredient: _filteredIngredients[index],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
