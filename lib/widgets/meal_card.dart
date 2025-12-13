import 'package:flutter/material.dart';
import '../firebase_service.dart';
import '../models/meal.dart';
import '../services/firebase_service.dart';

class MealCard extends StatefulWidget {
  final Meal meal;
  const MealCard({required this.meal});

  @override
  State<MealCard> createState() => _MealCardState();
}

class _MealCardState extends State<MealCard> {
  bool isFav = false;

  @override
  void initState() {
    super.initState();
    _checkFav();
  }

  void _checkFav() async {
    isFav = await FirebaseService.isFavorite(widget.meal.id);
    setState(() {});
  }

  void _toggleFav() async {
    if (isFav) {
      await FirebaseService.removeFavorite(widget.meal.id);
    } else {
      await FirebaseService.addFavorite(widget.meal);
    }
    setState(() => isFav = !isFav);
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Card(
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          child: Column(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
                  child: Image.network(widget.meal.thumbnail, fit: BoxFit.cover, width: double.infinity),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(widget.meal.name, textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
        Positioned(
          top: 6,
          right: 6,
          child: IconButton(
            icon: Icon(isFav ? Icons.favorite : Icons.favorite_border,
                color: Colors.red),
            onPressed: _toggleFav,
          ),
        )
      ],
    );
  }
}
