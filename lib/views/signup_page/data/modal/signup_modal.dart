class SignupReq {
  String? fullName;
  String? phone;
  String? email;

  SignupReq({this.fullName, this.phone, this.email});

  SignupReq.fromJson(Map<String, dynamic> json) {
    fullName = json['full_name'];
    phone = json['phone'];
    email = json['email'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['full_name'] = this.fullName;
    data['phone'] = this.phone;
    data['email'] = this.email;
    return data;
  }
}


class SignupRes {
  int? status;
  String? message;

  SignupRes({this.status, this.message});

  SignupRes.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    return data;
  }
}

