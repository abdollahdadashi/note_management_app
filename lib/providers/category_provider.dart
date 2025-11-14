import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:note_management_app/core/models/category_model.dart';

class CategoryProvider with ChangeNotifier {
  final List<CategoryModel> _categories = [];

  List<CategoryModel> get categories => _categories;

  void addCategory(String title) {
    _categories.add(
      CategoryModel(id: DateTime.now().toIso8601String(), title: title),
    );
    notifyListeners();
  }

  void deleteCategory(String id) {
    _categories.removeWhere((cat) => cat.id == id);
    notifyListeners();
  }
}
