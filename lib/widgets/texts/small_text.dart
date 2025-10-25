import 'package:envoyer/constants/colors.dart';
import 'package:envoyer/constants/fonts.dart';
import 'package:flutter/material.dart';
class SmallText extends StatelessWidget {
  const SmallText({super.key, required this.text, this.color});
  final String text;
  final Color? color;
  @override
  Widget build(BuildContext context) {
    return Text(
                text,
                style: TextStyle(
                    fontFamily: AppFont.fontFamily,
                    fontSize: AppFont.smallFontSize
                    ,color: color ?? AppColor.blackText),
              );
  }
}