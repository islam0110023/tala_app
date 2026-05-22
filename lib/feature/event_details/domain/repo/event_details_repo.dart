import 'package:dartz/dartz.dart';
import 'package:tala_app/core/errors/failure.dart';
import 'package:tala_app/feature/event_details/data/model/booking_event_model.dart';
import 'package:tala_app/feature/event_details/data/model/payment_intent_model.dart';

abstract class EventDetailsRepo {
  Future<Either<Failure, BookingEventModel>> createEventBooking({
    required String eventId,
    required int numberOfTicket,
  });
  Future<Either<Failure, PaymentIntentModel>> makePayment({required String bookingId});
}
