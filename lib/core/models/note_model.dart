enum NoteStatus { draft, completed }

class NoteModel {
  final String id;
  final String categoryId;
  String title;
  String content;
  NoteStatus status;

  NoteModel({
    required this.id,
    required this.categoryId,
    required this.title,
    required this.content,
    required this.status,
  });
}
