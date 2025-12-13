import 'package:cloud_firestore/cloud_firestore.dart';
import 'models/meal.dart';

class FirebaseService {
  final _db = FirebaseFirestore.instance;

  Future<void> addFavorite(Meal meal) async {
    await _db.collection('favorites').doc(meal.id).set({
      'id': meal.id,
      'name': meal.name,
      'thumbnail': meal.thumbnail,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }


  Future<void> removeFavorite(String mealId) async {
    await _db.collection('favorites').doc(mealId).delete();
  }


  Future<bool> isFavorite(String mealId) async {
    final doc = await _db.collection('favorites').doc(mealId).get();
    return doc.exists;
  }


  Stream<List<Meal>> getFavorites() {
    return _db.collection('favorites').orderBy('createdAt', descending: true).snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data();
        return Meal(
          id: data['id'],
          name: data['name'],
          thumbnail: data['thumbnail'],
        );
      }).toList();
    });
  }
}
