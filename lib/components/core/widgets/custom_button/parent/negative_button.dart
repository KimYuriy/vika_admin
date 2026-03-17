import 'package:flutter/material.dart';
import 'package:vika_admin/components/core/widgets/custom_button/parent/custom_button.dart';

class NegativeButton extends StatelessWidget {
  final void Function() onPressed;
  final String text;
  final Icon? leadingIcon;

  const NegativeButton({
    super.key,
    required this.onPressed,
    required this.text,
    this.leadingIcon,
  });

  @override
  Widget build(BuildContext context) {
    return CustomButton(
      color: Colors.red,
      onPressed: onPressed,
      text: text,
      leadingIcon: leadingIcon,
    );
  }
}