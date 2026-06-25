import 'package:flutter/material.dart';
import 'package:meals/models/meal.dart';
import 'package:meals/screen/meals.dart';
import 'package:meals/widget/category_grid_items.dart';
import 'package:meals/data/dommy_data.dart';
import 'package:meals/models/category.dart';

class CategoriesScreen extends StatelessWidget {
  CategoriesScreen({super.key, required this.onTogglefavourite});

  void Function(Meal) onTogglefavourite;

  void _selectedCategory(BuildContext context, Category category) {
    final filteredcategory = dummyMeals
        .where((meal) => meal.categories.contains(category.id))
        .toList();

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (ctx) => MealsScreen(
          meals: filteredcategory,
          title: category.title,
          onTogglefavourite: onTogglefavourite,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GridView(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1.5,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
      ),
      children: [
        for (final category in availableCategories)
          CategoryGridItems(
            category: category,
            onselectcategory: () {
              _selectedCategory(context, category);
            },
          ),
      ],
    );
  }
}
