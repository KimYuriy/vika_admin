import 'package:flutter/material.dart';
import 'package:vika_admin/components/core/widgets/custom_button/parent/custom_button.dart';

class NeutralButton extends StatelessWidget {
  final void Function() onPressed;
  final String text;
  final Icon? leadingIcon;

  const NeutralButton({
    super.key,
    required this.onPressed,
    required this.text,
    this.leadingIcon,
  });

  @override
  Widget build(BuildContext context) {
    return CustomButton(
      color: Colors.black,
      onPressed: onPressed,
      text: text,
      leadingIcon: leadingIcon,
    );
  }
}