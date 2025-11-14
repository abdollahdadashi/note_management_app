import 'package:flutter/material.dart';
import 'package:note_management_app/core/models/note_model.dart';
import 'package:note_management_app/providers/note_provider.dart';
import 'package:provider/provider.dart';

class AddEditNote extends StatefulWidget {
  final String categoryId;
  final NoteModel? note;
  const AddEditNote({super.key, required this.categoryId, this.note});

  @override
  State<AddEditNote> createState() => _AddEditNoteState();
}

class _AddEditNoteState extends State<AddEditNote> {
  NoteStatus status = NoteStatus.draft;
  final formKey = GlobalKey<FormState>();
  final titleController = TextEditingController();
  final contentController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.note != null) {
      titleController.text = widget.note!.title;
      contentController.text = widget.note!.content;
      status = widget.note!.status;
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<NoteProvider>(context);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(widget.note != null ? 'ویرایش' : 'یادداشت جدید'),
        actions: [
          IconButton(
            onPressed: () {
              if (formKey.currentState?.validate() ?? false) {
                if (widget.note == null) {
                  provider.addNote(
                    widget.categoryId,
                    titleController.text,
                    contentController.text,
                    status,
                  );
                } else {
                  provider.editeNote(
                    widget.note!.id,
                    titleController.text,
                    contentController.text,
                    status,
                  );
                }
                Navigator.pop(context);
              }
            },
            icon: Icon(Icons.check),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Form(
              key: formKey,
              child: TextFormField(
                controller: titleController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'لطفا عنوان یادداشت رو بنویس!';
                  }
                  return null;
                },
                decoration: const InputDecoration(labelText: "عنوان یادداشت"),
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("وضعیت:", style: TextStyle(fontSize: 16)),
                DropdownButton<NoteStatus>(
                  value: status,
                  items: const [
                    DropdownMenuItem(
                      value: NoteStatus.draft,
                      child: Text("Draft"),
                    ),
                    DropdownMenuItem(
                      value: NoteStatus.completed,
                      child: Text("Completed"),
                    ),
                  ],
                  onChanged: (val) => setState(() => status = val!),
                ),
              ],
            ),
            Expanded(
              child: Form(
                child: TextFormField(
                  controller: contentController,
                  maxLines: null,
                  decoration: const InputDecoration(labelText: "متن یادداشت"),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
