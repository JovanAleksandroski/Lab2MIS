import 'package:flutter/material.dart';
import 'screens/categories_screen.dart';
import 'screens/meal_detail_screen.dart';
import 'screens/meals_screen.dart';

// Student: Jovan Aleksandorski
// Index: 211248

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(MealApp());
}


IconButton(
icon: Icon(Icons.favorite),
onPressed: () {
Navigator.pushNamed(context, FavoritesScreen.routeName);
},
),

class MealApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recipes',
      theme: ThemeData(primarySwatch: Colors.teal),
      initialRoute: '/',
      routes: {
        '/': (_) => CategoriesScreen(),
        MealsScreen.routeName: (_) => MealsScreen(),
        MealDetailScreen.routeName: (_) => MealDetailScreen(),
      },
    );
  }
}
