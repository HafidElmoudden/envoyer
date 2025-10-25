import 'package:envoyer/constants/colors.dart';
import 'package:envoyer/constants/fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OnboardingItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final String image;

  const OnboardingItem({
    Key? key,
    required this.title,
    required this.subtitle,
    required this.image,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 32),
          SvgPicture.asset(
            image,
            height: 300,
          ),
          const SizedBox(height: 64),
          Text(
            title,
            style: TextStyle(
                fontSize: AppFont.headFontSize,
                fontWeight: AppFont.semiBold,
                fontFamily: AppFont.fontFamily),
          ),
          const SizedBox(height: 16),
          Text(
            subtitle,
            style: TextStyle(
                fontSize: AppFont.secondFontSize,
                color: AppColor.darkGray,
                fontFamily: AppFont.fontFamily),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
