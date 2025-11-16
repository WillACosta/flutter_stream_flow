import 'package:flutter/material.dart';

extension UiContextExtensions on BuildContext {
  void showSnackBar({
    String? message,
    String? actionLabel,
    VoidCallback? onActionPressed,
  }) {
    if (message == null) return;

    final snackBar = SnackBar(
      content: Text(message),
      action: SnackBarAction(
        label: actionLabel ?? 'Ok',
        onPressed: onActionPressed ?? () {},
      ),
    );

    ScaffoldMessenger.of(this).showSnackBar(snackBar);
  }
}
