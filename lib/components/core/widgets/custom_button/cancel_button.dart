import 'package:flutter/material.dart';
import 'package:vika_admin/components/core/widgets/custom_button/parent/negative_button.dart';

class CancelButton extends StatelessWidget {
  final void Function()? onPressed;
  final String? text;

  const CancelButton({
    super.key,
    this.text,
    this.onPressed
  });

  @override
  Widget build(BuildContext context) {
    return NegativeButton(
      onPressed: () => onPressed != null ? onPressed!() : Navigator.pop(context),
      text: text ?? 'Отменить',
    );
  }
}