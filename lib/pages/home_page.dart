import 'package:flutter/material.dart';
import 'package:note_management_app/pages/note_list_page.dart';
import 'package:note_management_app/providers/category_provider.dart';
import 'package:note_management_app/widgets/category_list_tile.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void addNewCategory(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    showDialog(
      context: context,
      builder: (_) {
        final controller = TextEditingController();
        return AlertDialog(
          title: const Text("پوشه جدید"),
          content: Form(
            key: formKey,
            child: TextFormField(
              controller: controller,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'لطفا اسم پوشه رو بنویس!';
                }
                return null;
              },
              decoration: const InputDecoration(labelText: "اسم پوشه"),
            ),
          ),
          actions: [
            TextButton(
              child: const Text("بیخیال"),
              onPressed: () => Navigator.pop(context),
            ),
            ElevatedButton(
              child: const Text("افزودن"),
              onPressed: () {
                if (formKey.currentState?.validate() ?? false) {
                  Provider.of<CategoryProvider>(
                    context,
                    listen: false,
                  ).addCategory(controller.text.trim());
                  Navigator.pop(context);
                }
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('دفترچه یادداشت'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Consumer<CategoryProvider>(
          builder: (context, categoryProvider, child) {
            return categoryProvider.categories.isEmpty
                ? Center(
                    child: Text(
                      'رو + بزن و اولین پوشه ات رو بساز!',
                      style: TextStyle(fontSize: 16),
                    ),
                  )
                : GridView.builder(
                    shrinkWrap: true,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                        ),
                    itemCount: categoryProvider.categories.length,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => NoteListPage(
                                category: categoryProvider.categories[index],
                              ),
                            ),
                          );
                        },
                        child: CategoryListTile(
                          title: categoryProvider.categories[index].title,
                        ),
                      );
                    },
                  );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          addNewCategory(context);
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
