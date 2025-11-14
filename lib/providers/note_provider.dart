import 'package:flutter/material.dart';
import 'package:note_management_app/core/models/note_model.dart';

class NoteProvider with ChangeNotifier {
  final List<NoteModel> _notes = [];

  List<NoteModel> notesList(String categoryId) {
    return _notes.where((n) => n.categoryId == categoryId).toList();
  }

  void addNote(
    String categoryId,
    String title,
    String content,
    NoteStatus status,
  ) {
    _notes.add(
      NoteModel(
        id: DateTime.now().toIso8601String(),
        categoryId: categoryId,
        title: title,
        content: content,
        status: status,
      ),
    );
    notifyListeners();
  }

  void deleteNote(String id) {
    _notes.removeWhere((n) => n.id == id);
    notifyListeners();
  }

  void editeNote(String id, String title, String content, NoteStatus status) {
    final index = _notes.indexWhere((n) => n.id == id);
    _notes[index].title = title;
    _notes[index].content = content;
    _notes[index].status = status;
    notifyListeners();
  }
}
