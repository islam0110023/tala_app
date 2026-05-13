import 'package:dartz/dartz.dart';
import 'package:tala_app/core/errors/failure.dart';
import 'package:tala_app/feature/event_details/data/model/booking_event_model.dart';
import 'package:tala_app/feature/event_details/domain/repo/event_details_repo.dart';

class CreateEventBookingUseCase {
  CreateEventBookingUseCase(this.repo);

  final EventDetailsRepo repo;
  Future<Either<Failure, BookingEventModel>> call({
    required String eventId,
    required int numberOfTicket,
  }) async {
    return await repo.createEventBooking(
      eventId: eventId,
      numberOfTicket: numberOfTicket,
    );
  }
}
