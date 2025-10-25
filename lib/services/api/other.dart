import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:envoyer/constants/api.dart';
import 'package:http/http.dart';

class OtherApi {
  static Future<String> getTermsOfService() async {
    Response response = await http.get(Uri.parse('$baseUrl/termes-of-service'));
    final dynamic data = jsonDecode(response.body);
    if (response.statusCode == 200) {
      return data["data"]["body"].toString();
    } else {
      throw Exception("Error occured while fetching for terms of service.");
    }
  }

  static Future<String> getAbout() async {
    Response response = await http.get(Uri.parse('$baseUrl/about'));
    final dynamic data = jsonDecode(response.body);
    if (response.statusCode == 200) {
      return data["data"]["body"].toString();
    } else {
      throw Exception("Error occured while fetching for about.");
    }
  }
}
