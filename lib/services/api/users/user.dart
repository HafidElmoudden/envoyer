import 'dart:convert';
import 'package:envoyer/constants/api.dart';
import 'package:envoyer/models/responses.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:http/http.dart';

class UserApi {
  static Future<ApiBaseResponse> edit(BuildContext context,
      {String? name,
      String? email,
      String? password,
      String? phoneNumber,
      String? mode}) async {
    late Response response;
    Map<String, String> body = {};
    if (name != null) {
      body["name"] = name;
    }
    if (email != null) {
      body["email"] = email;
    }
    if (password != null) {
      body["password"] = password;
    }
    if (phoneNumber != null) {
      body["phone_number"] = phoneNumber;
    }

    if (mode != null && kDebugMode) {
      //TODO: Change the id (354) to the actual user id
      response = await http.patch(
          Uri.parse(
            '$baseUrl/users/354',
          ),
          body: body,
          headers: {
            'x-mock-response-name': mode,
            'Authorization': 'Bearer $token',
          });
    } else {
      response = await http
          .patch(Uri.parse('$baseUrl/users/354'), body: body, headers: {
        'Authorization': 'Bearer $token',
      });
    }

    final dynamic data = jsonDecode(response.body);
    if (data["success"] == true) {
      return ApiBaseResponse(ResponseStatus.success,
          data: UserData.fromJson(data["data"]));
    } else {
      return ApiBaseResponse(ResponseStatus.error, message: data["message"]);
    }
  }
}
