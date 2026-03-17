import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final Color color;
  final VoidCallback onPressed;
  final String text;
  final Icon? leadingIcon;

  const CustomButton({
    super.key,
    required this.color,
    required this.onPressed,
    required this.text,
    this.leadingIcon,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor: color,
        side: BorderSide(color: color),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      label: Text(text),
      icon: leadingIcon
    );
  }
}