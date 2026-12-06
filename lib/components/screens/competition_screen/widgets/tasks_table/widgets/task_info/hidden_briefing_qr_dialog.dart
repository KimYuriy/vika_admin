import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:vika_lib/vika_lib.dart';

String hiddenQrFileName(String taskName) {
  final forbidden = RegExp(r'[<>:"/\\|?*\u0000-\u001F]');
  var name = taskName.replaceAll(forbidden, ' ').replaceAll(RegExp(r'\s+'), ' ').trim();
  while (name.endsWith('.') || name.endsWith(' ')) {
    name = name.substring(0, name.length - 1).trimRight();
  }
  if (name.isEmpty) {
    name = 'Задание';
  }
  const suffix = ' скрытый.png';
  const maxLength = 240;
  if (name.length + suffix.length > maxLength) {
    name = name.substring(0, maxLength - suffix.length).trimRight();
    while (name.endsWith('.') || name.endsWith(' ')) {
      name = name.substring(0, name.length - 1);
    }
  }
  return '$name$suffix';
}

class HiddenBriefingQrDialog extends StatefulWidget {
  final int taskId;
  final String taskName;

  const HiddenBriefingQrDialog({
    super.key,
    required this.taskId,
    required this.taskName,
  });

  @override
  State<HiddenBriefingQrDialog> createState() => _HiddenBriefingQrDialogState();
}

class _HiddenBriefingQrDialogState extends State<HiddenBriefingQrDialog> {
  bool _saving = false;

  Future<Uint8List> _renderQrPng(String payload) async {
    const size = 1024.0;
    final painter = QrPainter(
      data: payload,
      version: QrVersions.auto,
      gapless: true,
      eyeStyle: const QrEyeStyle(
        eyeShape: QrEyeShape.square,
        color: Colors.black,
      ),
      dataModuleStyle: const QrDataModuleStyle(
        dataModuleShape: QrDataModuleShape.square,
        color: Colors.black,
      ),
    );
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    canvas.drawRect(
      const Rect.fromLTWH(0, 0, size, size),
      Paint()..color = Colors.white,
    );
    painter.paint(canvas, const Size(size, size));
    final image = await recorder.endRecording().toImage(size.toInt(), size.toInt());
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    return bytes!.buffer.asUint8List();
  }

  Future<void> _download() async {
    if (_saving) {
      return;
    }
    setState(() => _saving = true);
    try {
      final payload = HiddenBriefingModel.qrPayload(widget.taskId);
      final fileName = hiddenQrFileName(widget.taskName);
      final bytes = await _renderQrPng(payload);
      String? filePath;
      if (Platform.isLinux || Platform.isMacOS || Platform.isWindows) {
        filePath = await FilePicker.platform.saveFile(
          dialogTitle: 'Сохранить QR-код',
          fileName: fileName,
          type: FileType.custom,
          allowedExtensions: const ['png'],
        );
      } else if (Platform.isAndroid || Platform.isIOS) {
        final directory = await FilePicker.platform.getDirectoryPath();
        if (directory != null) {
          filePath = '$directory/$fileName';
        }
      }
      if (filePath == null) {
        return;
      }
      if (!filePath.toLowerCase().endsWith('.png')) {
        filePath = '$filePath.png';
      }
      await File(filePath).writeAsBytes(bytes);
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final payload = HiddenBriefingModel.qrPayload(widget.taskId);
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
          onPressed: _saving ? null : _download,
          child: Text(_saving ? 'Сохранение...' : 'Скачать'),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Закрыть'),
        ),
      ],
    );
  }
}
