import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:tala_app/feature/event_details/data/model/booking_event_model.dart';

abstract class EventDetailsRemoteDataSource {
  Future<BookingEventModel> createEventBooking({
    required String eventId,
    required int numberOfTicket,
  });
}

class EventDetailsRemoteDataSourceImpl extends EventDetailsRemoteDataSource {
  @override
  Future<BookingEventModel> createEventBooking({
    required String eventId,
    required int numberOfTicket,
  }) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      throw FirebaseFunctionsException(
        code: 'unauthenticated',
        message: 'Login required',
      );
    }

    final functions = FirebaseFunctions.instanceFor(region: 'us-central1');
    final callable = functions.httpsCallable('createEventBooking');

    final result = await callable.call({
      'eventId': eventId,
      'numberOfTickets': numberOfTicket,
    });
    final data = BookingEventModel.fromJson(result.data as Map<String, dynamic>);
    return data;
  }
}
