import 'package:envoyer/models/responses.dart';
import 'package:envoyer/services/api/users/notifications.dart';
import 'package:envoyer/utils/applocalizations.dart';
import 'package:envoyer/widgets/base_layout.dart';
import 'package:envoyer/widgets/cards/notification_card.dart';
import 'package:flutter/material.dart';

import '../constants/colors.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  @override
  void initState() {
    // NotificationsApi.markeNotificationAsRead(54).then((value) {
    //   if (value.status == ResponseStatus.success) {
    //     print(value.message);
    //   } else {
    //     print(value.message);
    //   }
    // },);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BaseLayout(
      title: t(context).notifications,
      child: Expanded(
        child: FutureBuilder(
          future: NotificationsApi.getUserNotifications(),
          builder: (ctx, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(
                  child: CircularProgressIndicator(
                color: AppColor.black,
              ));
            } else if (snapshot.hasError) {
              print(snapshot.stackTrace);
              return Text(t(context).notificationsError);
            } else if (snapshot.hasData) {
              List<UserNotification> notifications = snapshot.data?.data;
              return ListView.separated(
                separatorBuilder: (context, index) => const SizedBox(height: 13),
                itemCount: notifications.length,
                itemBuilder: (context, index) {
                  var notification = notifications[index];
                  return NotificationCard(
                    data: notification,
                  );
                },
              );
            } else {
              return Text(t(context).notificationsEmpty);
            }
          },
        ),
      ),
    );
  }
}
