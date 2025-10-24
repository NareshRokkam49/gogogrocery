class SubcribePlanRes {
  int? status;
  String? message;
  List<Result>? result;

  SubcribePlanRes({this.status, this.message, this.result});

  SubcribePlanRes.fromJson(Map<String, dynamic> json) {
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
  String? subscribePlanName;
  String? subscribePlanType;
  int? discountPercentage;
  int? amount;
  int? days;
  int? status;
  String? createdAt;
  String? updatedAt;

  Result(
      {this.id,
      this.subscribePlanName,
      this.subscribePlanType,
      this.discountPercentage,
      this.amount,
      this.days,
      this.status,
      this.createdAt,
      this.updatedAt});

  Result.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    subscribePlanName = json['subscribe_plan_name'];
    subscribePlanType = json['subscribe_plan_type'];
    discountPercentage = json['discount_percentage'];
    amount = json['amount'];
    days = json['days'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['subscribe_plan_name'] = this.subscribePlanName;
    data['subscribe_plan_type'] = this.subscribePlanType;
    data['discount_percentage'] = this.discountPercentage;
    data['amount'] = this.amount;
    data['days'] = this.days;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
