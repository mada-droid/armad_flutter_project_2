import '../entities/bid.dart';
import '../repositories/job_repository.dart';

class SubmitBidUseCase {
  final JobRepository repository;

  SubmitBidUseCase({required this.repository});

  Future<Bid> call(Bid bid) async {
    return await repository.submitBid(bid);
  }
}
