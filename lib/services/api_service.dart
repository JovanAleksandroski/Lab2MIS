import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category.dart';
import '../models/meal.dart';

class ApiService {
  static const String base = 'https://www.themealdb.com/api/json/v1/1';

  Future<List<Category>> fetchCategories() async {
    final res = await http.get(Uri.parse('$base/categories.php'));
    if (res.statusCode == 200) {
      final j = json.decode(res.body);
      final cats = (j['categories'] as List).map((e) => Category.fromJson(e)).toList();
      return cats;
    } else {
      throw Exception('Failed to load categories');
    }
  }

  Future<List<Meal>> fetchMealsByCategory(String category) async {
    final res = await http.get(Uri.parse('$base/filter.php?c=$category'));
    if (res.statusCode == 200) {
      final j = json.decode(res.body);
      final meals = (j['meals'] as List).map((e) => Meal.fromFilterJson(e)).toList();
      return meals;
    } else {
      throw Exception('Failed to load meals for $category');
    }
  }

  Future<List<Meal>> searchMeals(String query) async {
    final res = await http.get(Uri.parse('$base/search.php?s=${Uri.encodeQueryComponent(query)}'));
    if (res.statusCode == 200) {
      final j = json.decode(res.body);
      if (j['meals'] == null) return [];
      final meals = (j['meals'] as List).map((e) => Meal.fromLookupJson(e)).toList();
      return meals;
    } else {
      throw Exception('Search failed');
    }
  }

  Future<Meal?> lookupMeal(String id) async {
    final res = await http.get(Uri.parse('$base/lookup.php?i=$id'));
    if (res.statusCode == 200) {
      final j = json.decode(res.body);
      if (j['meals'] == null) return null;
      return Meal.fromLookupJson(j['meals'][0]);
    } else {
      throw Exception('Lookup failed');
    }
  }

  Future<Meal> randomMeal() async {
    final res = await http.get(Uri.parse('$base/random.php'));
    if (res.statusCode == 200) {
      final j = json.decode(res.body);
      return Meal.fromLookupJson(j['meals'][0]);
    } else {
      throw Exception('Random failed');
    }
  }
}
