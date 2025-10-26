import '../entities/job.dart';
import '../repositories/job_repository.dart';

class GetJobByIdUseCase {
  final JobRepository repository;

  GetJobByIdUseCase({required this.repository});

  Future<Job> call(String id) async {
    return await repository.getJobById(id);
  }
}