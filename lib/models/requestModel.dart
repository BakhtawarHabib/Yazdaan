class RequestModel {
  final String uid;
  final num totalRequests;
  final num pendingCount;
  final List<PendingRequest> pending;
  final List<RequestHistory> history;

  RequestModel({
    required this.uid,
    required this.totalRequests,
    required this.pendingCount,
    required this.pending,
    required this.history,
  });

  factory RequestModel.fromJson(Map<String, dynamic> json) {
    return RequestModel(
      uid: json['uid'],
      totalRequests: json['total_requests'] ?? 0,
      pendingCount: json['pending_count'] ?? 0,
      pending:
          (json['pending'] as List)
              .map((e) => PendingRequest.fromJson(e))
              .toList(),
      history:
          (json['history'] as List)
              .map((e) => RequestHistory.fromJson(e))
              .toList(),
    );
  }
}

class PendingRequest {
  final String requestId;
  final String requestType;
  final String status;
  final String requestDate;
  final num amount; // Here, ensure 'amount' can handle nulls
  final String? changeType;
  final String? fieldName;
  final String? newValue;

  PendingRequest({
    required this.requestId,
    required this.requestType,
    required this.status,
    required this.requestDate,
    required this.amount,
    this.changeType,
    this.fieldName,
    this.newValue,
  });

  factory PendingRequest.fromJson(Map<String, dynamic> json) {
    return PendingRequest(
      requestId: json['request_id'],
      requestType: json['request_type'],
      status: json['status'],
      requestDate: json['request_date'],
      amount: json['amount'] ?? 0,
      changeType: json['change_type'],
      fieldName: json['field_name'],
      newValue: json['new_value'],
    );
  }
}

class RequestHistory {
  final String requestId;
  final String requestType;
  final String status;
  final String requestDate;
  final String actionDate;
  final num amount;

  RequestHistory({
    required this.requestId,
    required this.requestType,
    required this.status,
    required this.requestDate,
    required this.actionDate,
    required this.amount,
  });

  factory RequestHistory.fromJson(Map<String, dynamic> json) {
    return RequestHistory(
      requestId: json['request_id'],
      requestType: json['request_type'],
      status: json['status'],
      requestDate: json['request_date'],
      actionDate: json['action_date'],
      amount: json['amount'] ?? 0,
    );
  }
}
