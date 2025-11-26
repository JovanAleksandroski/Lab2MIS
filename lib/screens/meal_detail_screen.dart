import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/meal.dart';
import 'package:url_launcher/url_launcher.dart';

class MealDetailScreen extends StatefulWidget {
  static const routeName = '/meal-detail';
  final String? mealId;
  MealDetailScreen({this.mealId});

  @override
  _MealDetailScreenState createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  final ApiService api = ApiService();
  Meal? _meal;
  bool _loading = true;

  // flag to ensure didChangeDependencies logic runs only once
  bool _isInit = false;
  String? _mealId;

  @override
  void initState() {
    super.initState();
    // НЕ прави ModalRoute.of(context) или други .of(context) тука!
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_isInit) {
      _isInit = true;
      // Ако mealId е проследено во widget (на пример од random), користи тоа,
      // инаку земи од route arguments - ова е СИГУРНО место за користење на context.
      _mealId = widget.mealId ?? ModalRoute.of(context)?.settings.arguments as String?;
      if (_mealId == null) {
        // нема id -> нема што да бараме
        setState(() => _loading = false);
      } else {
        _fetchMeal(_mealId!);
      }
    }
  }

  Future<void> _fetchMeal(String id) async {
    setState(() => _loading = true);
    try {
      final meal = await api.lookupMeal(id);
      setState(() {
        _meal = meal;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Грешка при вчитување на рецепт')));
    } finally {
      setState(() => _loading = false);
    }
  }

  Future<void> _openYoutube(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Не може да се отвори YouTube')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_meal?.name ?? 'Рецепт'),
      ),
      body: _loading
          ? Center(child: CircularProgressIndicator())
          : _meal == null
          ? Center(child: Text('Не е пронајден рецепт'))
          : SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.network(_meal!.thumbnail, fit: BoxFit.cover, width: double.infinity),
              SizedBox(height: 12),
              Text(_meal!.name, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              SizedBox(height: 12),
              Text('Состојки:', style: TextStyle(fontWeight: FontWeight.bold)),
              ..._meal!.ingredients.map((m) {
                final ing = m.keys.first;
                final meas = m.values.first;
                return Text('- $ing — $meas');
              }),
              SizedBox(height: 12),
              Text('Инструкции:', style: TextStyle(fontWeight: FontWeight.bold)),
              SizedBox(height: 6),
              Text(_meal!.instructions ?? 'Нема инструкции'),
              SizedBox(height: 12),
              if (_meal!.youtube != null && _meal!.youtube!.isNotEmpty)
                ElevatedButton.icon(
                  onPressed: () => _openYoutube(_meal!.youtube!),
                  icon: Icon(Icons.play_circle_outline),
                  label: Text('Отвори YouTube'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
