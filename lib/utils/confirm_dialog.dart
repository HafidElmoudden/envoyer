import 'package:envoyer/utils/applocalizations.dart';
import 'package:flutter/material.dart';

void showConfirmDialog(
    BuildContext context, String title, String message, Function onConfirm, {Color confirmButtonColor = Colors.black}) {
  Widget confirmButton = TextButton(
    child: Text(t(context).confirm, style: TextStyle(color: confirmButtonColor),),
    onPressed: () {
      onConfirm();
      Navigator.of(context).pop();
    },
  );

  Widget closeButton = TextButton(
    child: Text(t(context).close),
    onPressed: () {
      Navigator.of(context).pop();
    },
  );

  AlertDialog alert = AlertDialog(
    title: Text(title),
    content: Text(message),
    actions: [
      closeButton,
      confirmButton,
    ],
  );

  showDialog(
    context: context,
    builder: (BuildContext context) {
      return alert;
    },
  );
}
