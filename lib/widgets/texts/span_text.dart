import 'package:envoyer/constants/colors.dart';
import 'package:envoyer/constants/fonts.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class SpanText extends StatelessWidget {
  SpanText({super.key, required this.text, required this.highlightText, this.onTap, this.hightlightColor, this.color});
  String text;
  String highlightText;
  Function? onTap;
  Color? hightlightColor;
  Color? color;
  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        text: text,
        style:  TextStyle(
          fontSize: AppFont.secondFontSize,
          color: color ?? AppFont.secondColor,
        ),
        children: [
          TextSpan(
            text: "  $highlightText",
            style: TextStyle(
              color: hightlightColor ?? AppColor.blackText ,
              fontSize: AppFont.smallFontSize
            ),
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                if(onTap != null){
                  onTap!();
                }
              },
          ),
        ],
      ),
    );
  }
}
