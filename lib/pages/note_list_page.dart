import 'package:flutter/material.dart';
import 'package:note_management_app/core/models/category_model.dart';
import 'package:note_management_app/pages/add_edit_note.dart';
import 'package:note_management_app/providers/note_provider.dart';
import 'package:note_management_app/widgets/note_list_tile.dart';
import 'package:provider/provider.dart';

class NoteListPage extends StatelessWidget {
  final CategoryModel category;
  const NoteListPage({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text(category.title)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Consumer<NoteProvider>(
          builder: (context, noteProvider, child) {
            return noteProvider.notesList(category.id).isEmpty
                ? Center(
                    child: Text(
                      'رو + بزن و اولین یادداشتت رو بنویس!',
                      style: TextStyle(fontSize: 16),
                    ),
                  )
                : ListView.builder(
                    itemCount: noteProvider.notesList(category.id).length,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => AddEditNote(
                                categoryId: category.id,
                                note: noteProvider.notesList(
                                  category.id,
                                )[index],
                              ),
                            ),
                          );
                        },
                        child: NoteListTile(
                          note: noteProvider.notesList(category.id)[index],
                        ),
                      );
                    },
                  );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AddEditNote(categoryId: category.id),
            ),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
