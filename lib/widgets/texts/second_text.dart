import 'package:envoyer/constants/colors.dart';
import 'package:envoyer/constants/fonts.dart';
import 'package:flutter/material.dart';
class SecondaryText extends StatelessWidget {
  SecondaryText({super.key, required this.text, this.color, this.alignment, this.isEllipsis = true, this.bold});
  final String text;
  Color? color;
  TextAlign? alignment;
  bool? isEllipsis;
  bool? bold;
  @override
  Widget build(BuildContext context) {
    return Text(
                text,
                textAlign: alignment ?? TextAlign.start,
                overflow: isEllipsis == true ? TextOverflow.ellipsis : TextOverflow.visible,
                softWrap: true,
                style: TextStyle(
                    fontFamily: AppFont.fontFamily,
                    fontSize: AppFont.secondFontSize,
                    color: color ?? AppColor.secondTextColor,
                    fontWeight: bold == true ? AppFont.semiBold : null
                    ),
              );
  }
}