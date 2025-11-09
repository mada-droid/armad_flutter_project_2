import '../entities/bid.dart';
import '../repositories/job_repository.dart';

class GetBidsForJobUseCase {
  final JobRepository repository;

  GetBidsForJobUseCase({required this.repository});

  Future<List<Bid>> call(String jobId) async {
    return await repository.getBidsForJob(jobId);
  }
}