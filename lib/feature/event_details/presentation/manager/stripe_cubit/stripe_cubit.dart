import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:tala_app/feature/event_details/domain/use_case/make_payment_use_case.dart';

part 'stripe_state.dart';

class StripeCubit extends Cubit<StripeState> {
  StripeCubit(this.makePaymentUseCase) : super(StripeInitial());
  final MakePaymentUseCase makePaymentUseCase;
  Future<void> makePayment({required String bookingId}) async {
    emit(StripeLoading());
    final result = await makePaymentUseCase.call(bookingId: bookingId);
    result.fold((failure) => emit(StripeFailure(failure.errMessage)), (data) {
      if (data.paymentIntentClientSecret=='') {
        emit(StripeSecret());
        return;
      }
      emit(StripeSuccess());
    });
  }
}
