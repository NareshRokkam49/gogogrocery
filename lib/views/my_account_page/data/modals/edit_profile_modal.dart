class UpdateProfileRes {
  int? status;
  String? message;
  String?errors;


  List<Result>? result;

  UpdateProfileRes({this.status, this.message, this.result});

  UpdateProfileRes.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
        errors = json['errors'];

    if (json['result'] != null) {
      result = <Result>[];
      json['result'].forEach((v) {
        result!.add(new Result.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
        data['errors'] = this.errors;

    if (this.result != null) {
      data['result'] = this.result!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Result {
  int? id;
  String? phone;
  int? fullName;
  String? email;
  String? image;
  int? status;
  String? createdAt;
  String? updatedAt;

  Result(
      {this.id,
      this.phone,
      this.fullName,
      this.email,
      this.image,
      this.status,
      this.createdAt,
      this.updatedAt});

  Result.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    phone = json['phone'];
    fullName = json['full_name'];
    email = json['email'];
    image = json['image'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['phone'] = this.phone;
    data['full_name'] = this.fullName;
    data['email'] = this.email;
    data['image'] = this.image;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}

//  req
class UpdateProfileReq {
  int? userId;
  String? fullName;
  String? email;
  int? phone;
  String? profileImage;

  UpdateProfileReq(
      {this.userId, this.fullName, this.email, this.phone, this.profileImage});

  UpdateProfileReq.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    fullName = json['full_name'];
    email = json['email'];
    phone = json['phone'];
    profileImage = json['profile_image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['user_id'] = this.userId;
    data['full_name'] = this.fullName;
    data['email'] = this.email;
    data['phone'] = this.phone;
    data['profile_image'] = this.profileImage;
    return data;
  }
}
