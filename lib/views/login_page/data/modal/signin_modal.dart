class SigninReq {
  String? phone;

  SigninReq({this.phone});

  SigninReq.fromJson(Map<String, dynamic> json) {
    phone = json['phone'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['phone'] = this.phone;
    return data;
  }
}
class SigninRes {
  int? status;
  String? message;
  Result? result;

  SigninRes({this.status, this.message, this.result});

  SigninRes.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    result =
        json['result'] != null ? new Result.fromJson(json['result']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.result != null) {
      data['result'] = this.result!.toJson();
    }
    return data;
  }
}
//res
class Result {
  String? message;
  int? userId;
  int? otp;

  Result({this.message, this.userId, this.otp});

  Result.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    userId = json['user_id'];
    otp = json['otp'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    data['user_id'] = this.userId;
    data['otp'] = this.otp;
    return data;
  }
}
