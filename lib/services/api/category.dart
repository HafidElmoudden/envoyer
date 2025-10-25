import 'dart:convert';

import 'package:envoyer/constants/api.dart';
import 'package:envoyer/models/category.dart';
import 'package:envoyer/models/responses.dart';
import 'package:http/http.dart' as http;
import 'package:http/http.dart';

class CategoryApi {
  static Future<ApiBaseResponse<List<Category>>> getCategories() async {
    final Response response = await http.get(Uri.parse('$baseUrl/categories'));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      print(data["data"]);
      final List<Category> categories = (data["data"] as List<dynamic>)
          .map((e) => Category.fromJson(e as Map<String, dynamic>))
          .toList();
      return ApiBaseResponse(ResponseStatus.success, data: categories);
    } else {
      final data = jsonDecode(response.body);
      return ApiBaseResponse(ResponseStatus.success, message: data["message"]);
    }
  }

  static Future<ApiBaseResponse<List<SubCategory>>> getSubCategories(
      int categoryId) async {
    //TODO: Change 1 to the actual category id
    final Response response =
        await http.get(Uri.parse('$baseUrl/categories/1/sub-categories'));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List<SubCategory> subCategories = (data["data"] as List<dynamic>)
          .map((e) => SubCategory.fromJson(e as Map<String, dynamic>))
          .toList();
      return ApiBaseResponse(ResponseStatus.success, data: subCategories);
    } else {
      final data = jsonDecode(response.body);
      return ApiBaseResponse(ResponseStatus.success, message: data["message"]);
    }
  }
}
