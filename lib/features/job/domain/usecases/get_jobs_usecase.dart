import '../entities/job.dart';
import '../repositories/job_repository.dart';

class GetJobsUseCase {
  final JobRepository repository;

  GetJobsUseCase({required this.repository});

  Future<List<Job>> call({String? category, JobStatus? status}) async {
    return await repository.getJobs(category: category, status: status);
  }
}