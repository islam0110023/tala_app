import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:tala_app/feature/event_details/data/model/init_payment_sheet_input_model.dart';
import 'package:tala_app/feature/event_details/data/model/payment_intent_model.dart';

class StripeService {
  Future<PaymentIntentModel> createPaymentIntent(String bookingId) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      throw FirebaseFunctionsException(
        code: 'unauthenticated',
        message: 'Login required',
      );
    }

    final functions = FirebaseFunctions.instanceFor(region: 'us-central1');
    //final callable = functions.httpsCallable('createBookingPaymentIntent');
    final callable = functions.httpsCallable('createEventBookingCheckout');

    final result = await callable.call({
      'eventId': bookingId,
      'numberOfTickets': 1,
    });
    final data = PaymentIntentModel.fromJson(
      result.data as Map<String, dynamic>,
    );
    return data;
  }

  Future initPaymentSheet({
    required InitPaymentSheetInputModel initPaymentSheetInputModel,
  }) async {
    await Stripe.instance.initPaymentSheet(
      paymentSheetParameters: SetupPaymentSheetParameters(
        paymentIntentClientSecret: initPaymentSheetInputModel.clientSecret,
        customerEphemeralKeySecret:
            initPaymentSheetInputModel.ephemeralKeySecret,
        customerId: initPaymentSheetInputModel.customerId,
        merchantDisplayName: 'TALA',
      ),
    );
  }

  Future displayPaymentSheet() async {
    await Stripe.instance.presentPaymentSheet();
  }

  Future makePayment(String bookingId) async {
    final publishableKey = await StripeService().getPublisherKey();
    Stripe.publishableKey = publishableKey;
    final paymentIntentModel = await createPaymentIntent(bookingId);
    if (paymentIntentModel.free) return;
    if (paymentIntentModel.paymentIntentClientSecret == '') {
      return paymentIntentModel;
    }

    final initPaymentSheetInputModel = InitPaymentSheetInputModel(
      clientSecret: paymentIntentModel.paymentIntentClientSecret,
      customerId: paymentIntentModel.customerId,
      ephemeralKeySecret: paymentIntentModel.customerEphemeralKeySecret,
    );
    await initPaymentSheet(
      initPaymentSheetInputModel: initPaymentSheetInputModel,
    );
    await displayPaymentSheet();
    return paymentIntentModel;
  }

  Future<String> getPublisherKey() async {
    final doc = await FirebaseFirestore.instance
        .collection('publisher_keys')
        .doc('stripe')
        .get();
    final data = doc.data();
    if (data == null || data['publishKey'] == null) {
      throw Exception('Stripe publishable key not found');
    }
    return data['publishKey'] as String;
  }

  //
  // Future<EphemeralKeyModel> createEphemeralKey(
  //     {required String customerId}) async {
  //   var response = await apiService.post(
  //       body: {'customer': customerId},
  //       contentType: Headers.formUrlEncodedContentType,
  //       url: 'https://api.stripe.com/v1/ephemeral_keys',
  //       token: ApiKeys.secretKey,
  //       headers: {
  //         'Authorization': "Bearer ${ApiKeys.secretKey}",
  //         'Stripe-Version': '2023-08-16',
  //       });
  //
  //   var ephermeralKey = EphemeralKeyModel.fromJson(response.data);
  //
  //   return ephermeralKey;
  // }
}
