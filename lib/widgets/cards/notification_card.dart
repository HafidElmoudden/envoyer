import 'package:envoyer/constants/colors.dart';
import 'package:envoyer/constants/configs.dart';
import 'package:envoyer/constants/fonts.dart';
import 'package:envoyer/models/responses.dart';
import 'package:envoyer/utils/format_date.dart';
import 'package:envoyer/widgets/message_box.dart';
import 'package:envoyer/widgets/new_tag.dart';
import 'package:envoyer/widgets/texts/small_head_text.dart';
import 'package:flutter/material.dart';

class NotificationCard extends StatelessWidget {
  const NotificationCard(
      {super.key, required this.data});
  final UserNotification data;

  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
            color: AppColor.appCardBackground,
            borderRadius: BorderRadius.circular(Config.appCardRadius),
            border: Border.all(
                width: 0.5, color: const Color.fromRGBO(196, 192, 201, 0.6))),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
          child: Column(children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Visibility(visible: data.readAt == false, child: const NewTag()),
                    const SizedBox(
                      width: 7,
                    ),
                    SizedBox(width: 230, child: SmallHeadText(text: data.payload["title"]!)),
                  ],
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, "/notificationdetails", arguments: data);
                  },
                  child: Container(
                    width: 25,
                    height: 25,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle, color: AppColor.cardActionBackground),
                    child: Icon(Icons.chevron_right, color: AppColor.blackText),
                  ),
                )
              ],
            ),
            const SizedBox(
              height: 13,
            ),
            MessageBox(
              message: data.payload["body"]!,
            ),
            const SizedBox(
              height: 13,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                // Text(
                //   "Thursday 08:12pm",
                //   style:
                //       TextStyle(fontFamily: AppFont.fontFamily, fontSize: 10, color: AppColor.blackText),
                // ),
                Text(
                  formatDate(data.createdAt),
                  style:
                      TextStyle(fontFamily: AppFont.fontFamily, fontSize: 10, color: AppColor.blackText),
                )
              ],
            )
          ]),
        ));
  }
}
