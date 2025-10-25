import '../entities/job.dart';
import '../repositories/job_repository.dart';

class PostJobUseCase {
  final JobRepository repository;

  PostJobUseCase({required this.repository});

  Future<Job> call(Job job) async {
    return await repository.postJob(job);
  }
}

