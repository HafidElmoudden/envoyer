import 'package:envoyer/constants/images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AppNotification extends StatelessWidget {
  AppNotification({super.key, required this.isNotified, this.onTap, this.color});
  bool isNotified;
  Function? onTap;
  Color? color;
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        IconButton(
          icon: SvgPicture.asset(Images.notification),
          onPressed: () {
            if (onTap != null) {
              onTap!();
            }
          },
        ),
        Visibility(
          visible: isNotified,
          child: Positioned(
            top: 14,
            right: 17,
            child: Container(
              width: 4,
              height: 4,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.red,
                boxShadow: [
                  BoxShadow(
                    color: Colors.red.withOpacity(0.5),
                    blurRadius: 1,
                    spreadRadius: 0.2,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
