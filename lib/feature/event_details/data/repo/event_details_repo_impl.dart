import 'package:dartz/dartz.dart';
import 'package:tala_app/core/errors/failure.dart';
import 'package:tala_app/feature/event_details/data/data_source/event_details_remote_data_source.dart';
import 'package:tala_app/feature/event_details/data/model/booking_event_model.dart';
import 'package:tala_app/feature/event_details/domain/repo/event_details_repo.dart';

class EventDetailsRepoImpl extends EventDetailsRepo {
  EventDetailsRepoImpl(this.remoteDataSource);

  final EventDetailsRemoteDataSource remoteDataSource;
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
}
