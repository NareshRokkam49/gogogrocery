class HomeReq {
  String? userId;

  HomeReq({this.userId});

  HomeReq.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['user_id'] = this.userId;
    return data;
  }
}
//res  

class HomeRes {
  int? status;
  String? message;
  String?  errors;
  List<Result>? result;

  HomeRes({this.status, this.message,this.errors, this.result});

  HomeRes.fromJson(Map<String, dynamic> json) {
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
        data['status'] = this.status;

    data['errors'] = this.errors;
    if (this.result != null) {
      data['result'] = this.result!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Result {
  UserData? userData;
  List<BannerData>? bannerData;
  List<ProductsData>? productsData;

  Result({this.userData, this.bannerData, this.productsData});

  Result.fromJson(Map<String, dynamic> json) {
    userData = json['user_data'] != null
        ? new UserData.fromJson(json['user_data'])
        : null;
    if (json['banner_data'] != null) {
      bannerData = <BannerData>[];
      json['banner_data'].forEach((v) {
        bannerData!.add(new BannerData.fromJson(v));
      });
    }
    if (json['products_data'] != null) {
      productsData = <ProductsData>[];
      json['products_data'].forEach((v) {
        productsData!.add(new ProductsData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.userData != null) {
      data['user_data'] = this.userData!.toJson();
    }
    if (this.bannerData != null) {
      data['banner_data'] = this.bannerData!.map((v) => v.toJson()).toList();
    }
    if (this.productsData != null) {
      data['products_data'] =
          this.productsData!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class UserData {
  int? id;
  int? phone;
  String? fullName;
  String? email;
  String? profileImage;
  int? status;
  String? createdAt;
  String? updatedAt;

  UserData(
      {this.id,
      this.phone,
      this.fullName,
      this.email,
      this.profileImage,
      this.status,
      this.createdAt,
      this.updatedAt});

  UserData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    phone = json['phone'];
    fullName = json['full_name'];
    email = json['email'];
    profileImage = json['profile_image'];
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
    data['profile_image'] = this.profileImage;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}

class BannerData {
  int? id;
  String? image;
  int? status;
  String? createdAt;
  String? updatedAt;

  BannerData(
      {this.id, this.image, this.status, this.createdAt, this.updatedAt});

  BannerData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    image = json['image'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['image'] = this.image;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}

class ProductsData {
  int? categoryId;
  String? categoryName;
  List<ProductsList>? productsList;

  ProductsData({this.categoryId, this.categoryName, this.productsList});

  ProductsData.fromJson(Map<String, dynamic> json) {
    categoryId = json['category_id'];
    categoryName = json['category_name'];
    if (json['products_list'] != null) {
      productsList = <ProductsList>[];
      json['products_list'].forEach((v) {
        productsList!.add(new ProductsList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['category_id'] = this.categoryId;
    data['category_name'] = this.categoryName;
    if (this.productsList != null) {
      data['products_list'] =
          this.productsList!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ProductsList {
  int? id;
  String? title;
  String? discountPrice;
  String? actualPrice;
  String? image;
  String? description;

  ProductsList(
      {this.id,
      this.title,
      this.discountPrice,
      this.actualPrice,
      this.image,
      this.description});

  ProductsList.fromJson(Map<String, dynamic> json) {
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
