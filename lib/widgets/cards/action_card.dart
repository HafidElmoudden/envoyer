import 'package:envoyer/constants/colors.dart';
import 'package:envoyer/constants/configs.dart';
import 'package:envoyer/constants/fonts.dart';
import 'package:envoyer/models/action_types.dart';
import 'package:envoyer/widgets/texts/second_text.dart';
import 'package:flutter/material.dart';

class ActionCard extends StatefulWidget {
  ActionCard(
      {super.key,
      required this.title,
      required this.icon,
      this.actionType,
      this.subTitle,
      this.switchValue,
      this.switchChangeHandler,
      this.onTap});
  String title;
  IconData icon;
  ActionType? actionType;
  String? subTitle;
  bool? switchValue;
  Function? switchChangeHandler;
  Function? onTap;
  @override
  State<ActionCard> createState() => _ActionCardState();
}

class _ActionCardState extends State<ActionCard> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if(widget.onTap != null) {
          widget.onTap!();
        }
      },
      child: Container(
        height: 54,
        decoration: BoxDecoration(
            color: AppColor.appCardBackground,
            borderRadius: BorderRadius.circular(Config.appCardRadius)
            ,border: Border.all(width: 0.4, color: const Color.fromRGBO(196, 192, 201, 0.6))),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
          child:
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Icon(widget.icon, size: 30,color: AppColor.lightGray ,),
            const SizedBox(width: 20,),
            Expanded(
              child: SecondaryText(
                text: widget.title,
                isEllipsis: widget.subTitle != null ? true : false,
              ),
            ),
            Visibility(
              visible: widget.subTitle != null,
              child: SizedBox(
                width: 50,
                child: SecondaryText(
                  text: widget.subTitle ?? "",
                ),
              ),
            ),
            SizedBox(
              width: 60,
              child: Row(mainAxisAlignment: MainAxisAlignment.end,children: [
                if (widget.actionType == ActionType.aSwitch)
                  Switch(
                    value: widget.switchValue ?? false,
                    activeColor: AppColor.black,
                    onChanged: (bool value) {
                      widget.switchChangeHandler!();
                    },
                  )
                else if (widget.actionType == ActionType.arrow)
                  Container(
                    decoration: BoxDecoration(
                        shape: BoxShape.circle, color: AppColor.cardActionBackground),
                    child: Icon(Icons.chevron_right, color: AppColor.blackText,),
                  )
              ]),
            )
          ]),
        ),
      ),
    );
  }
}
