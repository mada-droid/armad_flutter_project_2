import 'package:dio/dio.dart';
import '../../../../core/api/api_constants.dart';
import '../../../../core/mock/mock_data_service.dart';
import '../models/job_model.dart';
import '../models/bid_model.dart';
import '../../domain/entities/job.dart';

abstract class JobRemoteDataSource {
  Future<JobModel> postJob(JobModel job);
  Future<List<JobModel>> getJobs({String? category, JobStatus? status});
  Future<JobModel> getJobById(String id);
  Future<void> updateJob(JobModel job);
  Future<List<BidModel>> getBidsForJob(String jobId);
  Future<BidModel> submitBid(BidModel bid);
  Future<void> acceptBid(String bidId);
}

class JobRemoteDataSourceImpl implements JobRemoteDataSource {
  final Dio dio;
  final bool useMockData = false; // BACKEND INTEGRATION COMPLETE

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
  Future<List<BidModel>> getBidsForJob(String jobId) async {
    if (useMockData) {
      await Future.delayed(const Duration(milliseconds: 500));

      final bids = MockDataService.getOffersByJobId(jobId); // Mock still uses "offers"
      return bids.map((json) => BidModel.fromJson(json)).toList();
    }

    // Backend uses /job-bids endpoint
    final response = await dio.get('${ApiConstants.bids}?jobId=$jobId');
    return (response.data as List).map((json) => BidModel.fromJson(json)).toList();
  }

  @override
  Future<BidModel> submitBid(BidModel bid) async {
    if (useMockData) {
      await Future.delayed(const Duration(seconds: 1));

      final newBid = {
        'id': 'bid${MockDataService.mockOffers.length + 1}',
        ...bid.toJson(),
        'createdAt': DateTime.now().toIso8601String(),
      };

      MockDataService.mockOffers.add(newBid); // Mock still uses "offers"
      return BidModel.fromJson(newBid);
    }

    final response = await dio.post(ApiConstants.submitBid, data: bid.toJson());
    return BidModel.fromJson(response.data);
  }

  @override
  Future<void> acceptBid(String bidId) async {
    if (useMockData) {
      await Future.delayed(const Duration(milliseconds: 500));

      final index = MockDataService.mockOffers.indexWhere((o) => o['id'] == bidId);
      if (index != -1) {
        MockDataService.mockOffers[index]['status'] = 'accepted';
      }
      return;
    }

    await dio.post(ApiConstants.acceptBid.replaceAll('{id}', bidId));
  }
}