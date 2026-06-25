import 'package:flutter/material.dart';
import 'package:meals/models/meal.dart';
import 'package:meals/screen/categories.dart';
import 'package:meals/screen/meals.dart';
import 'package:meals/widget/main_drawer.dart';

class TabBarScreen extends StatefulWidget {
  const TabBarScreen({super.key});
  @override
  State<StatefulWidget> createState() {
    return _StateTabBarScreen();
  }
}

class _StateTabBarScreen extends State<TabBarScreen> {
  int _selectedPageIndex = 0;
  final List<Meal> _favouritemeal = [];
  void _togglefavouritemealstatus(Meal meal) {
    final isExisting = _favouritemeal.contains(meal);

    void _showinfomessage(String message) {
      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
    }

    if (isExisting) {
      setState(() {
        _favouritemeal.remove(meal);
        _showinfomessage('Meal is no longer a favourite');
      });
    } else {
      setState(() {
        _favouritemeal.add(meal);
        _showinfomessage('Marked as Favourite!');
      });
    }
  }

  var activepageTitle = 'Categories';

  void _selectpage(int index) {
    setState(() {
      _selectedPageIndex = index;
    });
  }

  void _setscreen(String identifier) {
    if (identifier == 'filters') {
    } else {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget activepage = CategoriesScreen(
      onTogglefavourite: _togglefavouritemealstatus,
    );

    if (_selectedPageIndex == 1) {
      activepage = MealsScreen(
        meals: _favouritemeal,
        onTogglefavourite: _togglefavouritemealstatus,
      );
      activepageTitle = 'Your Favourite';
    }

    return Scaffold(
      appBar: AppBar(title: Text(activepageTitle)),
      drawer: MainDrawer(onselectscreen: _setscreen),
      body: activepage,
      bottomNavigationBar: BottomNavigationBar(
        onTap: _selectpage,
        currentIndex: _selectedPageIndex,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.set_meal),
            label: 'Categories',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favourite',
          ),
        ],
      ),
    );
  }
}
