import 'package:envoyer/constants/colors.dart';
import 'package:envoyer/constants/fonts.dart';
import 'package:envoyer/utils/applocalizations.dart';
import 'package:flutter/cupertino.dart';

class NewTag extends StatelessWidget {
  const NewTag({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 28,
      height: 13,
      decoration: BoxDecoration(
          color: AppColor.newTagTextColor,
          borderRadius: BorderRadius.circular(3)),
      child: Center(child: Text(t(context).newWord, style: TextStyle(color: AppColor.whiteText, fontWeight: AppFont.semiBold, fontSize: 11),)),
    );
  }
}
