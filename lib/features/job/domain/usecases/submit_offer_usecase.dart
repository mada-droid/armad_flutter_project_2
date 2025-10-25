import '../entities/offer.dart';
import '../repositories/job_repository.dart';

class SubmitOfferUseCase {
  final JobRepository repository;

  SubmitOfferUseCase({required this.repository});

  Future<Offer> call(Offer offer) async {
    return await repository.submitOffer(offer);
  }
}
