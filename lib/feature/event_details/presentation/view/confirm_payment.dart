import 'package:flutter/material.dart';
import 'package:tala_app/feature/event_details/presentation/view/widget/confirm_payment_body.dart';

class ConfirmPayment extends StatelessWidget {
  const ConfirmPayment({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: ConfirmPaymentBody(),
    );
  }
}
