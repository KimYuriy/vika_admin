import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:vika_admin/components/core/widgets/image_expanded_dialog.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/widgets/audio_tile.dart';
import 'package:vika_lib/vika_lib.dart';

class HiddenBriefingDialog extends StatelessWidget {
  final HiddenBriefingModel briefing;

  const HiddenBriefingDialog({
    super.key,
    required this.briefing,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Скрытый брифинг'),
      content: SizedBox(
        width: 520,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (briefing.text != null && briefing.text!.isNotEmpty)
                Text(
                  briefing.text!,
                  textAlign: TextAlign.justify,
                ),
              if (briefing.images.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: SizedBox(
                    height: 170,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: briefing.images.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 8),
                      itemBuilder: (context, index) {
                        final source = Uint8List.fromList(base64.decode(briefing.images[index].stringifiedUint8ListFile));
                        return InkWell(
                          onTap: () => showDialog(
                            context: context,
                            builder: (_) => ImageExpandedDialog(source: source),
                          ),
                          child: Image.memory(source, height: 170),
                        );
                      },
                    ),
                  ),
                ),
              ...briefing.audios.map((audio) => AudioTile(audio: audio)),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Назад'),
        ),
      ],
    );
  }
}
