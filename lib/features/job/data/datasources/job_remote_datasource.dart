import 'package:dio/dio.dart';
import '../../../../core/api/api_constants.dart';
import '../../../../core/mock/mock_data_service.dart';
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
  final bool useMockData = true; // SET TO FALSE WHEN BACKEND IS READY

  JobRemoteDataSourceImpl({required this.dio});

  @override
  Future<JobModel> postJob(JobModel job) async {
    if (useMockData) {
      await Future.delayed(const Duration(seconds: 1));
      
      final newJob = {
        'id': 'job${MockDataService.mockJobs.length + 1}',
        ...job.toJson(),
        'createdAt': DateTime.now().toIso8601String(),
      };
      
      MockDataService.mockJobs.add(newJob);
      return JobModel.fromJson(newJob);
    }

    final response = await dio.post(ApiConstants.postJob, data: job.toJson());
    return JobModel.fromJson(response.data);
  }

  @override
  Future<List<JobModel>> getJobs({String? category, JobStatus? status}) async {
    if (useMockData) {
      await Future.delayed(const Duration(milliseconds: 500));
      
      var jobs = MockDataService.mockJobs;
      if (status != null) {
        jobs = jobs.where((job) => job['status'] == status.name).toList();
      }
      
      return jobs.map((json) => JobModel.fromJson(json)).toList();
    }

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
    if (useMockData) {
      await Future.delayed(const Duration(milliseconds: 300));
      
      final job = MockDataService.mockJobs.firstWhere((j) => j['id'] == id);
      return JobModel.fromJson(job);
    }

    final response = await dio.get(ApiConstants.jobById.replaceAll('{id}', id));
    return JobModel.fromJson(response.data);
  }

  @override
  Future<void> updateJob(JobModel job) async {
    if (useMockData) {
      await Future.delayed(const Duration(milliseconds: 300));
      
      final index = MockDataService.mockJobs.indexWhere((j) => j['id'] == job.id);
      if (index != -1) {
        MockDataService.mockJobs[index] = job.toJson();
      }
      return;
    }

    await dio.put(ApiConstants.jobById.replaceAll('{id}', job.id), data: job.toJson());
  }

  @override
  Future<List<OfferModel>> getOffersForJob(String jobId) async {
    if (useMockData) {
      await Future.delayed(const Duration(milliseconds: 500));
      
      final offers = MockDataService.getOffersByJobId(jobId);
      return offers.map((json) => OfferModel.fromJson(json)).toList();
    }

    final response = await dio.get('${ApiConstants.offers}?jobId=$jobId');
    return (response.data as List).map((json) => OfferModel.fromJson(json)).toList();
  }

  @override
  Future<OfferModel> submitOffer(OfferModel offer) async {
    if (useMockData) {
      await Future.delayed(const Duration(seconds: 1));
      
      final newOffer = {
        'id': 'offer${MockDataService.mockOffers.length + 1}',
        ...offer.toJson(),
        'createdAt': DateTime.now().toIso8601String(),
      };
      
      MockDataService.mockOffers.add(newOffer);
      return OfferModel.fromJson(newOffer);
    }

    final response = await dio.post(ApiConstants.submitOffer, data: offer.toJson());
    return OfferModel.fromJson(response.data);
  }

  @override
  Future<void> acceptOffer(String offerId) async {
    if (useMockData) {
      await Future.delayed(const Duration(milliseconds: 500));
      
      final index = MockDataService.mockOffers.indexWhere((o) => o['id'] == offerId);
      if (index != -1) {
        MockDataService.mockOffers[index]['status'] = 'accepted';
      }
      return;
    }

    await dio.post(ApiConstants.acceptOffer.replaceAll('{id}', offerId));
  }
}