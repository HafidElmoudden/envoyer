import 'package:envoyer/constants/colors.dart';
import 'package:envoyer/constants/fonts.dart';
import 'package:flutter/material.dart';
class HeadText extends StatelessWidget {
  const HeadText({super.key, required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Text(
                text,
                style: TextStyle(
                    color: AppColor.blackText,
                    fontFamily: AppFont.fontFamily,
                    fontWeight: AppFont.semiBold,
                    fontSize: AppFont.headFontSize),
              );
  }
}