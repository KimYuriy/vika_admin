import 'package:flutter/material.dart';

class TextBriefingComponent extends StatelessWidget {
  final String title, content;

  const TextBriefingComponent({
    super.key,
    required this.title,
    required this.content
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          textAlign: TextAlign.justify,
          style: const TextStyle(
            color: Colors.red,
            fontSize: 20
          )
        ),
        const SizedBox(height: 5),
        Text(
          textAlign: TextAlign.justify,
          content,
          style: const TextStyle(
            fontSize: 20
          )
        ),
      ]
    );
  }
}