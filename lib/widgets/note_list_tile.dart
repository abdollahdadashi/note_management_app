import 'package:flutter/material.dart';
import 'package:note_management_app/core/models/note_model.dart';
import 'package:note_management_app/providers/note_provider.dart';
import 'package:provider/provider.dart';

class NoteListTile extends StatelessWidget {
  final NoteModel note;
  const NoteListTile({super.key, required this.note});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.onSurface.withAlpha(10),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(child: Text(note.title, overflow: TextOverflow.ellipsis)),
            IconButton(
              onPressed: () {
                Provider.of<NoteProvider>(
                  context,
                  listen: false,
                ).deleteNote(note.id);
              },
              icon: Icon(Icons.delete),
            ),
          ],
        ),
      ),
    );
  }
}
