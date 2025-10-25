import 'package:envoyer/constants/colors.dart';
import 'package:envoyer/utils/dp_from_pixel.dart';
import 'package:flutter/material.dart';

class Sheet extends StatelessWidget {
  Sheet(
      {super.key,
      required this.child,
      this.paddingVertical,
      this.paddingHorizontal});

  final Widget child;
  final Radius topRadius = const Radius.circular(28);
  double? paddingVertical;
  double? paddingHorizontal;

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return Positioned(
      bottom: 0,
      child: Container(
        width: width,
        decoration: BoxDecoration(
            borderRadius:
                BorderRadius.only(topLeft: topRadius, topRight: topRadius),
            color: AppColor.sheetBackgroundColor),
        child: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: paddingHorizontal ?? 17,
              vertical: paddingVertical != null ? getDpFromPixel(paddingVertical!, context) : getDpFromPixel(54, context)),
          child: child,
        ),
      ),
    );
  }
}
