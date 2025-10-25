import 'package:dio/dio.dart';
import '../../../../core/api/api_constants.dart';
import '../models/job_model.dart';
import '../models/offer_model.dart';
import '../../domain/entities/job.dart';

abstract class JobRemoteDataSource {
  Future<JobModel> postJob(JobModel job);
  Future<List<JobModel>> getJobs({String? category, JobStatus? status});
  Future<JobModel> getJobById(String id);
  Future<void> updateJob(JobModel job);
  Future<List<OfferModel>> getOffersForJob(String jobId);
  Future<OfferModel> submitOffer(OfferModel offer);
  Future<void> acceptOffer(String offerId);
}

class JobRemoteDataSourceImpl implements JobRemoteDataSource {
  final Dio dio;

  JobRemoteDataSourceImpl({required this.dio});

  @override
  Future<JobModel> postJob(JobModel job) async {
    final response = await dio.post(ApiConstants.postJob, data: job.toJson());
    return JobModel.fromJson(response.data);
  }

  @override
  Future<List<JobModel>> getJobs({String? category, JobStatus? status}) async {
    final response = await dio.get(
      ApiConstants.jobs,
      queryParameters: {
        if (category != null) 'category': category,
        if (status != null) 'status': status.name,
      },
    );
    return (response.data as List).map((json) => JobModel.fromJson(json)).toList();
  }

  @override
  Future<JobModel> getJobById(String id) async {
    final response = await dio.get(ApiConstants.jobById.replaceAll('{id}', id));
    return JobModel.fromJson(response.data);
  }

  @override
  Future<void> updateJob(JobModel job) async {
    await dio.put(ApiConstants.jobById.replaceAll('{id}', job.id), data: job.toJson());
  }

  @override
  Future<List<OfferModel>> getOffersForJob(String jobId) async {
    final response = await dio.get('${ApiConstants.offers}?jobId=$jobId');
    return (response.data as List).map((json) => OfferModel.fromJson(json)).toList();
  }

  @override
  Future<OfferModel> submitOffer(OfferModel offer) async {
    final response = await dio.post(ApiConstants.submitOffer, data: offer.toJson());
    return OfferModel.fromJson(response.data);
  }

  @override
  Future<void> acceptOffer(String offerId) async {
    await dio.post(ApiConstants.acceptOffer.replaceAll('{id}', offerId));
  }
}