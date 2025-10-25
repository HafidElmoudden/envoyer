import 'package:envoyer/constants/colors.dart';
import 'package:envoyer/constants/fonts.dart';
import 'package:flutter/material.dart';

class MessageBox extends StatelessWidget {
  const MessageBox({super.key, required this.message});
  final String message;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(border: Border.all(color: AppColor.lightGrayWithOpacity), borderRadius: BorderRadius.circular(5)),
      child: Padding(
        padding: const EdgeInsets.all(9.0),
        child: Text(message, style: TextStyle(
          fontSize: AppFont.smallFontSize,
          fontFamily: AppFont.fontFamily,
          color: AppColor.blackText
        ),),
      ),
    );
  }
}
