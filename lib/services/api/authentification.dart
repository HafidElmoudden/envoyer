import 'dart:convert';

import 'package:envoyer/models/responses.dart';
import 'package:envoyer/utils/applocalizations.dart';
import 'package:envoyer/utils/error_dialog.dart';
import 'package:envoyer/utils/succes_dialog.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:envoyer/constants/api.dart';
import 'package:http/http.dart';

class AuthApi {
  static Future<AuthResponse> login(
      BuildContext context, String email, String password,
      {String? mode}) async {
    late dynamic response;
    if (mode != null && kDebugMode) {
      response = await http.post(Uri.parse('$baseUrl/login'),
          body: {'email': email, 'password': password},
          headers: {'x-mock-response-name': mode});
    } else {
      response = await http.post(Uri.parse('$baseUrl/login'),
          body: {'email': email, 'password': password});
    }

    final dynamic data = jsonDecode(response.body);
    if (data["success"] == true) {
      return AuthResponse(ResponseStatus.success, token: data["data"]["token"]);
    } else {
      if (context.mounted) {
        showErrorDialog(context, data["message"]);
      }
      return AuthResponse(ResponseStatus.error, message: data["message"]);
    }
  }

  static Future<void> resetPassword(BuildContext context, String email) async {
    Response response =
        await http.post(Uri.parse('$baseUrl/password-reset'), body: {
      'email': email
    }, headers: {
      'Authorization': 'Bearer $token',
    });

    if (kDebugMode) {
      print(response.body);
    }
    if (response.statusCode == 200) {
      if (context.mounted) {
        showSuccessDialog(context, t(context).emailSentMessage);
      }
    } else {
      if (context.mounted) {
        showErrorDialog(context, t(context).resetPasswordError);
      }
    }
  }

  static Future<AuthResponse> register(BuildContext context, String name,
      String email, String password, String phone,
      {String? mode}) async {
    late Response response;
    if (mode != null && kDebugMode) {
      response = await http.post(Uri.parse('$baseUrl/register'), body: {
        'name': name,
        'email': email,
        'password': password,
        'phone_number': phone
      }, headers: {
        'x-mock-response-name': mode
      });
    } else {
      response = await http.post(Uri.parse('$baseUrl/register'), body: {
        'name': name,
        'email': email,
        'password': password,
        'phone_number': phone
      });
    }
    if (kDebugMode) {
      print(response.body);
    }
    final dynamic data = jsonDecode(response.body);
    if (response.statusCode == 200) {
      return AuthResponse(ResponseStatus.success);
    } else {
      if (context.mounted) {
        showErrorDialog(context, data["message"]);
      }
      return AuthResponse(ResponseStatus.error, message: data["message"]);
    }
  }

  static Future<AuthResponse> logOut(BuildContext context,
      {String? mode}) async {
    late Response response;

    if (mode != null && kDebugMode) {
      response = await http.post(Uri.parse('$baseUrl/logout'), headers: {
        'x-mock-response-name': mode,
        'Authorization': 'Bearer $token',
      });
    } else {
      response = await http.post(Uri.parse('$baseUrl/logout'), headers: {
        'Authorization': 'Bearer $token',
      });
    }

    if (kDebugMode) {
      print(response.body);
    }
    if (response.statusCode == 200) {
      if (context.mounted) {
        showSuccessDialog(context, t(context).logoutSuccessMessage);
      }
      return AuthResponse(ResponseStatus.success);
    } else {
      if (context.mounted) {
        showErrorDialog(context, t(context).logoutErrorMessage);
      }
      return AuthResponse(ResponseStatus.error);
    }
  }
}
