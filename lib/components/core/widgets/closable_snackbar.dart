import 'package:flutter/material.dart';

SnackBar getClosableSnackbar({required String text}) => SnackBar(
  content: Text(text),
  showCloseIcon: true,
  duration: const Duration(seconds: 5),
);