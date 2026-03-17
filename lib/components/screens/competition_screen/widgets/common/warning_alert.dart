import 'package:flutter/material.dart';
import 'package:vika_admin/components/core/widgets/custom_button/cancel_button.dart';
import 'package:vika_admin/components/core/widgets/custom_button/parent/positive_button.dart';

AlertDialog warningAlertDialog({
  required BuildContext context,
  required String titleText,
  required void Function() onSubmit
}) => AlertDialog(
  title: Text(titleText),
  actions: [
    const CancelButton(),
    PositiveButton(
      onPressed: () {
        onSubmit();
        Navigator.pop(context);
      },
      text: 'Да'
    )
  ],
);