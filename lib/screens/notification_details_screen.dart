import 'package:envoyer/constants/fonts.dart';
import 'package:envoyer/models/responses.dart';
import 'package:envoyer/services/api/users/notifications.dart';
import 'package:envoyer/utils/applocalizations.dart';
import 'package:envoyer/utils/format_date.dart';
import 'package:envoyer/widgets/Texts/second_text.dart';
import 'package:envoyer/widgets/base_layout.dart';
import 'package:envoyer/widgets/cards/notification_card.dart';
import 'package:envoyer/widgets/customs/custom_text_field.dart';
import 'package:flutter/material.dart';

import '../constants/colors.dart';

class NotificationDetailsScreen extends StatefulWidget {
  const NotificationDetailsScreen({super.key});

  @override
  State<NotificationDetailsScreen> createState() =>
      _NotificationDetailsScreenState();
}

class _NotificationDetailsScreenState extends State<NotificationDetailsScreen> {
  @override
  void didChangeDependencies() {
    if ((ModalRoute.of(context)?.settings.arguments as UserNotification)
            .readAt ==
        false) {
      NotificationsApi.markeNotificationAsRead(54).then(
        (value) {
          if (value.status == ResponseStatus.success) {
            print(value.message);
          } else {
            print(value.message);
          }
        },
      );
    }
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    final routes =
        ModalRoute.of(context)?.settings.arguments as UserNotification;

    return BaseLayout(
        title: t(context).notifications,
        child: Column(
          children: [
            CustomTextField(
              isWhite: true,
              label: t(context).title,
              readOnly: true,
              value: routes.payload["title"],
            ),
            const SizedBox(
              height: 18,
            ),
            CustomTextField(
              isWhite: true,
              label: t(context).content,
              readOnly: true,
              isMultiLines: true,
              nbrLines: 20,
              value: routes.payload["body"],
            ),
            const SizedBox(
              height: 18,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                SecondaryText(
                  color: AppColor.black,
                  text: formatDate(routes.createdAt),
                ),
              ],
            )
          ],
        ));
  }
}
