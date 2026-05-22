class PaymentIntentModel {
  factory PaymentIntentModel.fromJson(Map<String, dynamic> json) {
    return PaymentIntentModel(
      success: json['success'] ?? false,
      free: json['free'] ?? false,
      bookingId: json['bookingId'] ?? '',
      paymentIntentId: json['paymentIntentId'] ?? '',
      paymentIntentClientSecret: json['paymentIntentClientSecret'] ?? '',
      amount: json['amount'] ?? 0,
      currency: json['currency'] ?? '',
      status: json['status'] ?? '',
      paymentStatus: json['paymentStatus'] ?? '',
      eventStatus: json['eventStatus'] ?? '',
      customerId: json['customerId'] ?? '',
      customerEphemeralKeySecret: json['customerEphemeralKeySecret'] ?? '',
    );
  }

  PaymentIntentModel({
    required this.success,
    required this.free,
    required this.bookingId,
    required this.paymentIntentId,
    required this.paymentIntentClientSecret,
    required this.amount,
    required this.currency,
    required this.status,
    required this.paymentStatus,
    required this.eventStatus,
    required this.customerId,
    required this.customerEphemeralKeySecret,
  });
  final bool success;
  final bool free;
  final String bookingId;
  final String paymentIntentId;
  final String paymentIntentClientSecret;
  final num amount;
  final String currency;
  final String status;
  final String paymentStatus;
  final String eventStatus;
  final String customerId;
  final String customerEphemeralKeySecret;

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'free': free,
      'bookingId': bookingId,
      'paymentIntentId': paymentIntentId,
      'clientSecret': paymentIntentClientSecret,
      'amount': amount,
      'currency': currency,
      'status': status,
      'paymentStatus': paymentStatus,
      'eventStatus': eventStatus,
    };
  }
}
