import 'package:flutter/material.dart';
import 'package:vika_admin/components/core/widgets/custom_button/cancel_button.dart';
import 'package:vika_admin/components/core/widgets/custom_button/parent/positive_button.dart';

class SaveToServerAlertDialog extends StatefulWidget {
  final String operationName;
  final void Function(bool)? onSavePressed;
  const SaveToServerAlertDialog({
    super.key,
    required this.operationName,
    required this.onSavePressed
  });

  @override
  State<SaveToServerAlertDialog> createState() => _SaveToServerAlertDialogState();
}

class _SaveToServerAlertDialogState extends State<SaveToServerAlertDialog> {
  bool _saveToStorage = false;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text("Загрузить на сервер соревнования \"${widget.operationName}\"?"),
      content: CheckboxListTile(
        contentPadding: const EdgeInsets.all(0),
        title: const Text("Сохранить также на устройство"),
        value: _saveToStorage,
        onChanged: (newValue) => setState(() => _saveToStorage = newValue!)
      ),
      actions: [
        const CancelButton(),
        PositiveButton(
          onPressed: () {
            widget.onSavePressed?.call(_saveToStorage);
            Navigator.of(context).pop('dialog');
          },
          text: "Отправить"
        )
      ],
    );
  }
}