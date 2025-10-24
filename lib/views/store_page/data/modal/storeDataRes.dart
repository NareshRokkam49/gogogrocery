class StoreListRes {
  int? status;
  String? message;
  List<Result>? result;

  StoreListRes({this.status, this.message, this.result});

  StoreListRes.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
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
    if (this.result != null) {
      data['result'] = this.result!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Result {
  int? id;
  String? storeName;
  String? ownerName;
  String? email;
  String? phone;
  String? location;
  String? fullAddress;
  String? image;
  String? createdAt;
  String? updatedAt;

  Result(
      {this.id,
      this.storeName,
      this.ownerName,
      this.email,
      this.phone,
      this.location,
      this.fullAddress,
      this.image,
      this.createdAt,
      this.updatedAt});

  Result.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    storeName = json['store_name'];
    ownerName = json['owner_name'];
    email = json['email'];
    phone = json['phone'];
    location = json['location'];
    fullAddress = json['full_address'];
    image = json['image'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['store_name'] = this.storeName;
    data['owner_name'] = this.ownerName;
    data['email'] = this.email;
    data['phone'] = this.phone;
    data['location'] = this.location;
    data['full_address'] = this.fullAddress;
    data['image'] = this.image;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
