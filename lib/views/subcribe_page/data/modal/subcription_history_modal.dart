class SubcriptionHistoryRes {
  int? status;
  String? message;
  Result? result;

  SubcriptionHistoryRes({this.status, this.message, this.result});

  SubcriptionHistoryRes.fromJson(Map<String, dynamic> json) {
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
  int? yourBalance;
  List<UserHistorySubscriptions>? userHistorySubscriptions;

  Result({this.yourBalance, this.userHistorySubscriptions});

  Result.fromJson(Map<String, dynamic> json) {
    yourBalance = json['your_balance'];
    if (json['user_history_subscriptions'] != null) {
      userHistorySubscriptions = <UserHistorySubscriptions>[];
      json['user_history_subscriptions'].forEach((v) {
        userHistorySubscriptions!.add(new UserHistorySubscriptions.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['your_balance'] = this.yourBalance;
    if (this.userHistorySubscriptions != null) {
      data['user_history_subscriptions'] =
          this.userHistorySubscriptions!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class UserHistorySubscriptions {
  String? subscribePlanName;
  String? subscribePlanType;
  int? discountPercentage;
  String? amount;
  int? days;
  int? userId;

  UserHistorySubscriptions(
      {this.subscribePlanName,
      this.subscribePlanType,
      this.discountPercentage,
      this.amount,
      this.days,
      this.userId});

  UserHistorySubscriptions.fromJson(Map<String, dynamic> json) {
    subscribePlanName = json['subscribe_plan_name'];
    subscribePlanType = json['subscribe_plan_type'];
    discountPercentage = json['discount_percentage'];
    amount = json['amount'];
    days = json['days'];
    userId = json['user_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['subscribe_plan_name'] = this.subscribePlanName;
    data['subscribe_plan_type'] = this.subscribePlanType;
    data['discount_percentage'] = this.discountPercentage;
    data['amount'] = this.amount;
    data['days'] = this.days;
    data['user_id'] = this.userId;
    return data;
  }
}
