import 'package:dartz/dartz.dart';
import 'package:tala_app/core/errors/failure.dart';
import 'package:tala_app/feature/event_details/data/model/booking_event_model.dart';

abstract class EventDetailsRepo {
  Future<Either<Failure, BookingEventModel>> createEventBooking({
    required String eventId,
    required int numberOfTicket,
  });
}
