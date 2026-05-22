import 'package:dartz/dartz.dart';
import 'package:tala_app/core/errors/failure.dart';
import 'package:tala_app/feature/event_details/data/model/payment_intent_model.dart';
import 'package:tala_app/feature/event_details/domain/repo/event_details_repo.dart';

class MakePaymentUseCase {
  MakePaymentUseCase(this.repo);

  final EventDetailsRepo repo;
  Future<Either<Failure, PaymentIntentModel>> call({required String bookingId}) async {
    return await repo.makePayment(bookingId: bookingId);
  }
}
