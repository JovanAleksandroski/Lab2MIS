import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/category.dart';
import '../widgets/category_card.dart';
import 'meals_screen.dart';
import '../models/meal.dart';
import 'meal_detail_screen.dart';

class CategoriesScreen extends StatefulWidget {
  @override
  _CategoriesScreenState createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  final ApiService api = ApiService();
  List<Category> _all = [];
  List<Category> _filtered = [];
  bool _loading = true;
  final _searchCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() async {
    setState(() => _loading = true);
    try {
      final cats = await api.fetchCategories();
      setState(() {
        _all = cats;
        _filtered = cats;
      });
    } catch (e) {
      // handle
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error loading categories')));
    } finally {
      setState(() => _loading = false);
    }
  }

  void _onSearch(String q) {
    final v = q.toLowerCase();
    setState(() {
      _filtered = _all.where((c) => c.name.toLowerCase().contains(v) || c.description.toLowerCase().contains(v)).toList();
    });
  }

  void _openRandom() async {
    final meal = await api.randomMeal();
    Navigator.push(context, MaterialPageRoute(builder: (_) => MealDetailScreen(mealId: meal.id)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Категории'),
        actions: [
          IconButton(
            icon: Icon(Icons.shuffle),
            tooltip: 'Random recipe',
            onPressed: _openRandom,
          )
        ],
      ),
      body: _loading
          ? Center(child: CircularProgressIndicator())
          : Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _searchCtrl,
              onChanged: _onSearch,
              decoration: InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Пребарaj категории'),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.all(8),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.9, crossAxisSpacing: 8, mainAxisSpacing: 8),
              itemCount: _filtered.length,
              itemBuilder: (ctx, i) {
                final c = _filtered[i];
                return GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, MealsScreen.routeName, arguments: c.name);
                  },
                  child: CategoryCard(category: c),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
