import 'package:app2/widgets/my_text.dart';
import 'package:flutter/material.dart';

class DialogDelete extends StatelessWidget {
  final VoidCallback onYes;
  final String deleteMassege;
  const DialogDelete(
      {super.key, required this.onYes, required this.deleteMassege});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      title: MyText(text: deleteMassege),
      content: Row(
        children: [
          TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: MyText(text: 'No')),
          TextButton(onPressed: onYes, child: MyText(text: 'Yes')),
        ],
      ),
    );
  }
}
