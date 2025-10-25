import 'package:envoyer/constants/colors.dart';
import 'package:envoyer/constants/images.dart';
import 'package:envoyer/widgets/texts/small_head_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

void showErrorDialog(BuildContext context, String message) {
    WidgetsBinding.instance.addPostFrameCallback((_) {

  showDialog(
      context: context,
      builder: (_) {
        return Dialog(
          insetPadding:
              const EdgeInsets.symmetric(horizontal: 10, vertical: 50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
          child: Container(
            decoration: BoxDecoration(
                color: AppColor.baseLayoutBackground,
                borderRadius: BorderRadius.circular(28)),
            width: 450,
            height: 160,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(Images.cancel),
                  const SizedBox(
                    height: 20,
                  ),
                  SmallHeadText(
                      text: message,
                      isEllipsis: false,
                      alignment: TextAlign.center),
                ],
              ),
            ),
          ),
        );
      });
});
}
