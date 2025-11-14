import 'package:flutter/material.dart';

class CategoryListTile extends StatelessWidget {
  final String title;
  const CategoryListTile({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.folder, size: MediaQuery.of(context).size.width * 0.3),
        Text(title),
      ],
    );
  }
}
