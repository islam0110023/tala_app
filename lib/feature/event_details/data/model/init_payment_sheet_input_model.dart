class InitPaymentSheetInputModel {
  InitPaymentSheetInputModel({required this.clientSecret,  this.customerId,  this.ephemeralKeySecret});

  final String clientSecret;
  final String? customerId;
  final String? ephemeralKeySecret;
}