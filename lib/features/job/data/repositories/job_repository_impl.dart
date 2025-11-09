import '../../domain/entities/job.dart';
import '../../domain/entities/bid.dart';
import '../../domain/repositories/job_repository.dart';
import '../datasources/job_remote_datasource.dart';
import '../models/job_model.dart';
import '../models/bid_model.dart';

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
  Future<List<Bid>> getBidsForJob(String jobId) async {
    return await remoteDataSource.getBidsForJob(jobId);
  }

  @override
  Future<Bid> submitBid(Bid bid) async {
    final bidModel = BidModel(
      id: bid.id,
      jobId: bid.jobId,
      handymanId: bid.handymanId,
      handymanName: bid.handymanName,
      handymanImage: bid.handymanImage,
      proposedPrice: bid.proposedPrice,
      message: bid.message,
      status: bid.status,
      createdAt: bid.createdAt,
      rating: bid.rating,
      completedJobs: bid.completedJobs,
    );
    return await remoteDataSource.submitBid(bidModel);
  }

  @override
  Future<void> acceptBid(String bidId) async {
    await remoteDataSource.acceptBid(bidId);
  }

  @override
  Future<void> rejectBid(String bidId) async {
    // TODO: Implement reject in remote datasource
    throw UnimplementedError('Reject bid not implemented yet');
  }
}