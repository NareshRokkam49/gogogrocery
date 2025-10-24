import 'dart:convert';

CommonResponseModel commonResponseModelFromMap(String str) =>
    CommonResponseModel.fromMap(json.decode(str));

String commonResponseModelToMap(CommonResponseModel data) =>
    json.encode(data.toMap());

class CommonResponseModel {
  CommonResponseModel({
    this.message,
    this.statusCode,
    this.error,
  });

  String? message;
  int? statusCode;
  String? error;

  factory CommonResponseModel.fromMap(Map<String, dynamic> json) =>
      CommonResponseModel(
        message: json["message"],
        statusCode: json["status"],
        error: json["error"],
      );

  Map<String, dynamic> toMap() => {
        "message": message,
        "status": statusCode,
        "error": error,
      };
}
