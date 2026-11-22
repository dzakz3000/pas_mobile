import 'dart:convert';

LoginModel loginModelFromJson(String str) =>
    LoginModel.fromJson(json.decode(str));

String loginModelToJson(LoginModel data) => json.encode(data.toJson());

/// Semua field dibuat nullable supaya tidak error saat login gagal
/// (response gagal biasanya tidak membawa token).
class LoginModel {
  final bool? status;
  final String? message;
  final String? token;

  LoginModel({
    this.status,
    this.message,
    this.token,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) => LoginModel(
    status: json['status'],
    message: json['message'],
    token: json['token'],
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    'message': message,
    'token': token,
  };
}