import 'package:envoyer/constants/colors.dart';
import 'package:envoyer/constants/fonts.dart';
import 'package:flutter/material.dart';

class SmallHeadText extends StatelessWidget {
  const SmallHeadText({super.key, required this.text, this.isEllipsis = true, this.alignment});
  final String text;
  final bool isEllipsis;
  final TextAlign? alignment;
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      overflow: isEllipsis ? TextOverflow.ellipsis : TextOverflow.visible,
      // softWrap: true,
      textAlign: alignment,
      style: TextStyle(
          fontWeight: AppFont.semiBold,
          fontSize: AppFont.secondFontSize,
          color: AppColor.blackText,
          fontFamily: AppFont.fontFamily),
    );
  }
}