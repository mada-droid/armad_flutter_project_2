import '../entities/job.dart';
import '../entities/offer.dart';

abstract class JobRepository {
  Future<Job> postJob(Job job);
  Future<List<Job>> getJobs({String? category, JobStatus? status});
  Future<Job> getJobById(String id);
  Future<void> updateJob(Job job);
  Future<void> deleteJob(String id);
  Future<List<Offer>> getOffersForJob(String jobId);
  Future<Offer> submitOffer(Offer offer);
  Future<void> acceptOffer(String offerId);
  Future<void> rejectOffer(String offerId);
}