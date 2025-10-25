import 'package:flutter/material.dart';
import '../models/wine_model.dart';
import '../db/wine_database.dart';

class WineProvider extends ChangeNotifier {
  List<Wine> _wines = [];
  List<Wine> get wines => _wines;

  Future<void> fetchWines() async {
    _wines = await WineDatabase.instance.getAllWines();
    notifyListeners();
  }

  Future<void> addWine(Wine wine) async {
    await WineDatabase.instance.addWine(wine);
    await fetchWines();
  }
}
