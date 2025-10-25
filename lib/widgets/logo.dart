import 'package:envoyer/constants/colors.dart';
import 'package:envoyer/constants/images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Logo extends StatelessWidget {
  const Logo({super.key, this.isBlack = false});
  final bool isBlack;
  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(Images.logo, color:  isBlack == true ? AppColor.blackText : Colors.white,);
  }
}