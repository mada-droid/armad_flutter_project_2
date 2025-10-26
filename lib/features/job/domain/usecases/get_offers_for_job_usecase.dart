import '../entities/offer.dart';
import '../repositories/job_repository.dart';

class GetOffersForJobUseCase {
  final JobRepository repository;

  GetOffersForJobUseCase({required this.repository});

  Future<List<Offer>> call(String jobId) async {
    return await repository.getOffersForJob(jobId);
  }
}