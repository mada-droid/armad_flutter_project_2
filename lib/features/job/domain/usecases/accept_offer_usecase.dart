import '../repositories/job_repository.dart';

class AcceptOfferUseCase {
  final JobRepository repository;

  AcceptOfferUseCase({required this.repository});

  Future<void> call(String offerId) async {
    await repository.acceptOffer(offerId);
  }
}