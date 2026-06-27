import 'package:flutter/material.dart';

enum SnackBarType { success, error }

void showCustomSnackBar(
  BuildContext context,
  String message, {
  SnackBarType type = SnackBarType.success,
}) {
  // Cache le SnackBar précédent s'il y en a un
  ScaffoldMessenger.of(context).hideCurrentSnackBar();

  final snackBar = SnackBar(
    content: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          type == SnackBarType.success
              ? Icons.check_circle_outline
              : Icons.error_outline,
          color: Colors.white,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            message,
            textAlign: TextAlign.center,
          ),
        ),
      ],
    ),
    backgroundColor: type == SnackBarType.success ? Colors.green : Colors.red,
    behavior: SnackBarBehavior.floating,
    // margin: EdgeInsets.only(bottom: MediaQuery.of(context).size.height - 120, left: 20, right: 20),
  );

  ScaffoldMessenger.of(context).showSnackBar(snackBar);
}