import 'package:flutter/material.dart';
import 'package:meals/models/meal.dart';
import 'package:meals/screen/meal_detail.dart';
import 'package:meals/widget/meal_item.dart';

class MealsScreen extends StatelessWidget {
  MealsScreen({
    super.key,
    required this.meals,
    this.title,
    required this.onTogglefavourite,
  });

  final String? title;
  final List<Meal> meals;
  void Function(Meal) onTogglefavourite;

  void selectmeal(BuildContext context, Meal meals) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (ctx) =>
            MealDetail(meals: meals, onTogglefavourite: onTogglefavourite),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget content = Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "Uh no......Nothing here",
            style: Theme.of(context).textTheme.headlineLarge!.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          SizedBox(height: 16),
          Text(
            'Try Selecting a Different Category',
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );

    if (meals.isNotEmpty) {
      content = ListView.builder(
        itemCount: meals.length,
        itemBuilder: (ctx, index) => MealItem(
          meals: meals[index],
          onselectmeal: (context, meals) => selectmeal(context, meals),
        ),
      );
    }
    if (title == null) {
      return content;
    }

    return Scaffold(
      appBar: AppBar(title: Text(title!)),
      body: content,
    );
  }
}
