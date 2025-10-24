class CategoryByProductRes {
  int? status;
  String? message;
  String? errors;
  List<Result>? result;

  CategoryByProductRes({this.status, this.message, this.errors, this.result});

  CategoryByProductRes.fromJson(Map<String, dynamic> json) {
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
  int? categoryId;
  String? categoryName;
  List<Products>? products;

  Result({this.categoryId, this.categoryName, this.products});

  Result.fromJson(Map<String, dynamic> json) {
    categoryId = json['category_id'];
    categoryName = json['category_name'];
    if (json['products'] != null) {
      products = <Products>[];
      json['products'].forEach((v) {
        products!.add(new Products.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['category_id'] = this.categoryId;
    data['category_name'] = this.categoryName;
    if (this.products != null) {
      data['products'] = this.products!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Products {
  int? id;
  String? title;
  String? discountPrice;
  String? actualPrice;
  String? image;
  String? description;

  Products(
      {this.id,
      this.title,
      this.discountPrice,
      this.actualPrice,
      this.image,
      this.description});

  Products.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    discountPrice = json['discount_price'];
    actualPrice = json['actual_price'];
    image = json['image'];
    description = json['description'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['discount_price'] = this.discountPrice;
    data['actual_price'] = this.actualPrice;
    data['image'] = this.image;
    data['description'] = this.description;
    return data;
  }
}
