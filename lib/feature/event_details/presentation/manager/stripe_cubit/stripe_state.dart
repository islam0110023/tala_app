part of 'stripe_cubit.dart';

@immutable
sealed class StripeState {}

final class StripeInitial extends StripeState {}

final class StripeLoading extends StripeState {}

final class StripeSuccess extends StripeState {}
final class StripeSecret extends StripeState {}

final class StripeFailure extends StripeState {
  StripeFailure(this.errMessage);

  final String errMessage;
}
