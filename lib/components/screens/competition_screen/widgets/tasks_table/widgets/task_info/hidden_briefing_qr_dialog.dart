import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:vika_lib/vika_lib.dart';

class HiddenBriefingQrDialog extends StatelessWidget {
  final int taskId;

  const HiddenBriefingQrDialog({
    super.key,
    required this.taskId,
  });

  @override
  Widget build(BuildContext context) {
    final payload = HiddenBriefingModel.qrPayload(taskId);
    return AlertDialog(
      title: const Text('QR скрытого брифинга'),
      content: SizedBox(
        width: 280,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            QrImageView(
              data: payload,
              size: 240,
            ),
            const SizedBox(height: 12),
            SelectableText(payload),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Закрыть'),
        ),
      ],
    );
  }
}
