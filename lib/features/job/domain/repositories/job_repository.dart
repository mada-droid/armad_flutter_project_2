import '../entities/job.dart';
import '../entities/bid.dart';

abstract class JobRepository {
  Future<Job> postJob(Job job);
  Future<List<Job>> getJobs({String? category, JobStatus? status});
  Future<Job> getJobById(String id);
  Future<void> updateJob(Job job);
  Future<void> deleteJob(String id);
  Future<List<Bid>> getBidsForJob(String jobId);
  Future<Bid> submitBid(Bid bid);
  Future<void> acceptBid(String bidId);
  Future<void> rejectBid(String bidId);
}