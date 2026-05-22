import 'package:dartz/dartz.dart';
import 'package:tala_app/core/errors/failure.dart';
import 'package:tala_app/core/services/stripe_service.dart';
import 'package:tala_app/feature/event_details/data/data_source/event_details_remote_data_source.dart';
import 'package:tala_app/feature/event_details/data/model/booking_event_model.dart';
import 'package:tala_app/feature/event_details/data/model/payment_intent_model.dart';
import 'package:tala_app/feature/event_details/domain/repo/event_details_repo.dart';

class EventDetailsRepoImpl extends EventDetailsRepo {
  EventDetailsRepoImpl(this.remoteDataSource, this.stripeService);

  final EventDetailsRemoteDataSource remoteDataSource;
  final StripeService stripeService;
  @override
  Future<Either<Failure, BookingEventModel>> createEventBooking({
    required String eventId,
    required int numberOfTicket,
  }) async {
    try {
      final data = await remoteDataSource.createEventBooking(
        eventId: eventId,
        numberOfTicket: numberOfTicket,
      );
      return right(data);
    } catch (e) {
      return left(AppFailure.fromException(e));
    }
  }

  @override
  Future<Either<Failure, PaymentIntentModel>> makePayment({
    required String bookingId,
  }) async {
    try {
      final data = await stripeService.makePayment(bookingId);
      return right(data);
    } catch (e) {
      return left(AppFailure.fromException(e));
    }
  }
}
