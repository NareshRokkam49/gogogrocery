class ProductDetailsRes {
  int? status;
  String? message;
  Result? result;

  ProductDetailsRes({this.status, this.message, this.result});

  ProductDetailsRes.fromJson(Map<String, dynamic> json) {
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

class Result {
  int? id;
  int? storeId;
  int? categoryId;
  String? title;
  String? discountPrice;
  String? actualPrice;
  String? image;
  String? description;
  int? status;
  String? createdAt;
  String? updatedAt;

  Result(
      {this.id,
      this.storeId,
      this.categoryId,
      this.title,
      this.discountPrice,
      this.actualPrice,
      this.image,
      this.description,
      this.status,
      this.createdAt,
      this.updatedAt});

  Result.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    storeId = json['store_id'];
    categoryId = json['category_id'];
    title = json['title'];
    discountPrice = json['discount_price'];
    actualPrice = json['actual_price'];
    image = json['image'];
    description = json['description'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['store_id'] = this.storeId;
    data['category_id'] = this.categoryId;
    data['title'] = this.title;
    data['discount_price'] = this.discountPrice;
    data['actual_price'] = this.actualPrice;
    data['image'] = this.image;
    data['description'] = this.description;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
