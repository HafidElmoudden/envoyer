import 'dart:convert';
import 'package:envoyer/constants/api.dart';
import 'package:envoyer/models/responses.dart';
import 'package:http/http.dart';
import 'package:http/http.dart' as http;

typedef Notifications = List<UserNotification>;

class NotificationsApi {
  static Future<ApiBaseResponse> getUserNotifications() async {
    //TODO: Change the id (345) to the actual user id
    Response response =
        await http.get(Uri.parse('$baseUrl/users/345/notifications'), headers: {
      'Authorization': 'Bearer $token',
    });

    final dynamic data = jsonDecode(response.body);
    if (data["success"] == true) {
      List<UserNotification> notifications = [];
      for (var item in data["data"]) {
        notifications.add(UserNotification.fromJson(item));
      }
      notifications.sort((a, b) {
        if (a.readAt == false && b.readAt != false) {
          return -1;
        } else if (a.readAt != false && b.readAt == false) {
          return 1;
        } else {
          return 0;
        }
      });
      return ApiBaseResponse(ResponseStatus.success, data: notifications);
    } else {
      return ApiBaseResponse(ResponseStatus.error, message: data["message"]);
    }
  }

  static Future<ApiBaseResponse> markeNotificationAsRead(
      int notificationId) async {
    Response response = await http.patch(
        Uri.parse('$baseUrl/notifications/$notificationId/mark-as-read'),
        headers: {
          'Authorization': 'Bearer $token',
        });
        print(response.body);
    final dynamic data = jsonDecode(response.body);
    if (data["success"] == true) {
      return ApiBaseResponse(ResponseStatus.success, message: data["message"]);
    } else {
      return ApiBaseResponse(ResponseStatus.error, message: data["message"]);
    }
  }
}
