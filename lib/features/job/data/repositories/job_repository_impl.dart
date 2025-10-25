import '../../domain/entities/job.dart';
import '../../domain/entities/offer.dart';
import '../../domain/repositories/job_repository.dart';
import '../datasources/job_remote_datasource.dart';
import '../models/job_model.dart';
import '../models/offer_model.dart';

class JobRepositoryImpl implements JobRepository {
  final JobRemoteDataSource remoteDataSource;

  JobRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Job> postJob(Job job) async {
    final jobModel = JobModel(
      id: job.id,
      title: job.title,
      description: job.description,
      initialPrice: job.initialPrice,
      status: job.status,
      userId: job.userId,
      category: job.category,
      createdAt: job.createdAt,
      scheduledDate: job.scheduledDate,
      images: job.images,
      location: job.location,
    );
    return await remoteDataSource.postJob(jobModel);
  }

  @override
  Future<List<Job>> getJobs({String? category, JobStatus? status}) async {
    return await remoteDataSource.getJobs(category: category, status: status);
  }

  @override
  Future<Job> getJobById(String id) async {
    return await remoteDataSource.getJobById(id);
  }

  @override
  Future<void> updateJob(Job job) async {
    final jobModel = JobModel(
      id: job.id,
      title: job.title,
      description: job.description,
      initialPrice: job.initialPrice,
      status: job.status,
      userId: job.userId,
      category: job.category,
      createdAt: job.createdAt,
      scheduledDate: job.scheduledDate,
      images: job.images,
      location: job.location,
    );
    await remoteDataSource.updateJob(jobModel);
  }

  @override
  Future<void> deleteJob(String id) async {
    // TODO: Implement delete in remote datasource
    throw UnimplementedError('Delete job not implemented yet');
  }

  @override
  Future<List<Offer>> getOffersForJob(String jobId) async {
    return await remoteDataSource.getOffersForJob(jobId);
  }

  @override
  Future<Offer> submitOffer(Offer offer) async {
    final offerModel = OfferModel(
      id: offer.id,
      jobId: offer.jobId,
      handymanId: offer.handymanId,
      handymanName: offer.handymanName,
      handymanImage: offer.handymanImage,
      proposedPrice: offer.proposedPrice,
      message: offer.message,
      status: offer.status,
      createdAt: offer.createdAt,
      rating: offer.rating,
      completedJobs: offer.completedJobs,
    );
    return await remoteDataSource.submitOffer(offerModel);
  }

  @override
  Future<void> acceptOffer(String offerId) async {
    await remoteDataSource.acceptOffer(offerId);
  }

  @override
  Future<void> rejectOffer(String offerId) async {
    // TODO: Implement reject in remote datasource
    throw UnimplementedError('Reject offer not implemented yet');
  }
}