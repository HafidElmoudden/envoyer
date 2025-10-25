import 'package:envoyer/constants/colors.dart';
import 'package:envoyer/constants/configs.dart';
import 'package:envoyer/constants/fonts.dart';
import 'package:flutter/material.dart';

import '../../models/button_variants.dart';
import '../Texts/second_text.dart';

class CustomButton extends StatelessWidget {
  CustomButton(
      {Key? key,
      required this.variant,
      required this.title,
      this.onTap,
      this.icon})
      : super(key: key);
  ButtonVariants variant;
  String title;
  Function? onTap;
  Widget? icon;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (onTap != null) {
          onTap!();
        }
      },
      child: Container(
        height: Config.buttonHeight,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(Config.buttonRadius),
            border: variant == ButtonVariants.secondary
                ? Border.all(color: AppColor.buttonSecondaryBorder)
                : null,
            color: variant == ButtonVariants.primary
                ? AppColor.buttonPrimary
                : AppColor.buttonSecondary),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          
          children: [
            if (icon != null) Visibility(visible: true, child: icon!),
            if (icon != null) const SizedBox(width: 8,),
            Align(
              child: SecondaryText(
                  text: title,
                  color: variant == ButtonVariants.primary
                      ? AppColor.whiteText
                      : AppColor.blackText),
            ),
          ],
        ),
      ),
    );
  }
}
