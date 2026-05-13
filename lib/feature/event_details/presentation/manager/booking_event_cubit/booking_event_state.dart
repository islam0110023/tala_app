part of 'booking_event_cubit.dart';

@immutable
sealed class BookingEventState {}

final class BookingEventInitial extends BookingEventState {}
final class BookingEventLoading extends BookingEventState {}
final class BookingEventSuccess extends BookingEventState {
  BookingEventSuccess(this.data);

  final BookingEventModel data;
}
final class BookingEventFailure extends BookingEventState {
  BookingEventFailure(this.errMessage);

  final String errMessage;
}
