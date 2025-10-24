class SubmitSubscriptionReq {
  String? userId;
  String? subscribeId;
  String? amount;

  SubmitSubscriptionReq({this.userId, this.subscribeId, this.amount});

  SubmitSubscriptionReq.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    subscribeId = json['subscribe_id'];
    amount = json['amount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['user_id'] = this.userId;
    data['subscribe_id'] = this.subscribeId;
    data['amount'] = this.amount;
    return data;
  }
}


//res

class SubmitSubscriptionRes {
  int? status;
  String? message;

  SubmitSubscriptionRes({this.status, this.message});

  SubmitSubscriptionRes.fromJson(Map<String, dynamic> json) {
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
