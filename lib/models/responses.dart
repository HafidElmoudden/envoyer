class LoginModes {
  static String success = "login";
  static String error = "login error";
  static String validationErrors = "login validation errors";
}

class RegisterModes {
  static String success = "register";
  static String validationErrors = "register validation errors";
}

class LogoutModes {
  static String success = "logout";
  static String error = "logout error";
}

class EditModes {
  static String success = "users.edit";
  static String validationErrors = "users.edit validation errors";
}

class UserData {
  int id;
  String name;
  String email;
  String phoneNumber;

  UserData(
      {required this.id,
      required this.name,
      required this.email,
      required this.phoneNumber});

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
        id: json["id"],
        name: json["name"],
        email: json["email"],
        phoneNumber: json["phone_number"]);
  }
}

class UserNotification {
  int id;
  String type;
  Map<String, dynamic> payload;
  dynamic readAt;
  String createdAt;
  UserNotification(
      {required this.id,
      required this.type,
      required this.payload,
      required this.readAt,
      required this.createdAt});

  factory UserNotification.fromJson(Map<String, dynamic> json) {
    return UserNotification(
        id: json["id"],
        type: json["type"],
        payload: json["payload"],
        readAt: json["read_at"],
        createdAt: json["created_at"]);
  }
}

class ApiBaseResponse<T> {
  final ResponseStatus status;
  T? data;
  String? message;

  ApiBaseResponse(this.status, {this.data, this.message});

  bool get isSuccess => status == ResponseStatus.success;
  bool get isError => status == ResponseStatus.error;
}

enum ResponseStatus {
  success,
  error;
}

class AuthResponse {
  final ResponseStatus status;
  String? message;
  String? token;

  AuthResponse(this.status, {this.message, this.token});

  bool get isSuccess => status == ResponseStatus.success;
  bool get isError => status == ResponseStatus.error;
}
