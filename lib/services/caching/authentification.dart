import 'package:flutter_secure_storage/flutter_secure_storage.dart';


class AuthService {
  static const authTokenKey = "auth_token";
  static const storage = FlutterSecureStorage();
  
  static Future<void> saveToken(String token) async {
    await storage.write(key: authTokenKey, value: token);
  }

  static Future<void> clearToken() async {
    await storage.delete(key: authTokenKey);
  }

  static Future<bool> isAuthentified() async {
    return await storage.read(key: authTokenKey) != null;
  } 
}