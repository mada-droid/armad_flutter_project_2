import '../repositories/job_repository.dart';

class AcceptOfferUseCase {
  final JobRepository repository;

  AcceptOfferUseCase({required this.repository});

  Future<void> call(String bidId) async {
    await repository.acceptBid(bidId);
  }
}