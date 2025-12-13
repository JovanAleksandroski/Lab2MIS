import 'package:flutter/material.dart';
import 'package:lab/firebase_service.dart';
import '../services/firebase_service.dart';
import '../widgets/meal_card.dart';

class FavoritesScreen extends StatelessWidget {
  static const routeName = '/favorites';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Омилени рецепти')),
      body: StreamBuilder(
        stream: FirebaseService.favoritesStream(),
        builder: (ctx, snap) {
          if (!snap.hasData) return Center(child: CircularProgressIndicator());
          final meals = snap.data as List;
          if (meals.isEmpty) return Center(child: Text('Нема омилени рецепти'));
          return GridView.builder(
            padding: EdgeInsets.all(8),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
            itemCount: meals.length,
            itemBuilder: (_, i) => MealCard(meal: meals[i]),
          );
        },
      ),
    );
  }
}
