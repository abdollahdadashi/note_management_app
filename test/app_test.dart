import 'package:flutter_test/flutter_test.dart';
import 'package:note_management_app/providers/note_provider.dart';
import 'package:note_management_app/core/models/note_model.dart';

void main() {
  group('NoteProvider Tests', () {
    late NoteProvider noteProvider;

    setUp(() {
      noteProvider = NoteProvider();
    });

    test('Add note increases list length', () {
      noteProvider.addNote('category1', 'title1', 'content1', NoteStatus.draft);
      expect(noteProvider.notesList('category1').length, 1);
    });

    test('Update note changes title and status', () {
      noteProvider.addNote('cat', 'Old Title', 'content', NoteStatus.completed);
      final note = noteProvider.notesList('cat').first;

      noteProvider.editeNote(
        note.id,
        'New Title',
        'content',
        NoteStatus.completed,
      );
      final updatedNote = noteProvider.notesList('cat').first;

      expect(updatedNote.title, 'New Title');
      expect(updatedNote.status, NoteStatus.completed);
    });

    test('Delete note removes it from the list', () {
      noteProvider.addNote('cat', 'To Delete', 'text', NoteStatus.completed);
      final note = noteProvider.notesList('cat').first;

      noteProvider.deleteNote(note.id);

      expect(noteProvider.notesList('cat').isEmpty, true);
    });
  });
}
