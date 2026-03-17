import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:vika_admin/components/core/widgets/custom_button/cancel_button.dart';

class ImageExpandedDialog extends StatelessWidget {
  final Uint8List source;
  
  const ImageExpandedDialog({
    super.key,
    required this.source
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      insetPadding: const EdgeInsets.symmetric(horizontal: 10),
      title: Text(
        "Просмотр изображения",
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.headlineMedium,
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          InteractiveViewer(
            maxScale: 3,
            child: Image.memory(
              source,
              height: 500,
            ),
          ),
          const SizedBox(height: 20),
          const CancelButton()
        ],
      )
    );
  }
}