import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:tala_app/feature/event_details/data/model/booking_event_model.dart';
import 'package:tala_app/feature/event_details/domain/use_case/create_event_booking_use_case.dart';

part 'booking_event_state.dart';

class BookingEventCubit extends Cubit<BookingEventState> {
  BookingEventCubit(this.createEventBookingUseCase)
    : super(BookingEventInitial());
  final CreateEventBookingUseCase createEventBookingUseCase;
  Future<void> createEventBooking({
    required String eventId,
    required int numberOfTicket,
  }) async {
    emit(BookingEventLoading());
    final result = await createEventBookingUseCase.call(
      eventId: eventId,
      numberOfTicket: numberOfTicket,
    );
    result.fold(
      (failure) => emit(BookingEventFailure(failure.errMessage)),
      (data) { emit(BookingEventSuccess(data));},
    );
  }
}
