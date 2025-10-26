import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/job.dart';
import '../../domain/entities/offer.dart';
import '../../domain/usecases/post_job_usecase.dart';
import '../../domain/usecases/get_jobs_usecase.dart';
import '../../domain/usecases/accept_offer_usecase.dart';

// Events
abstract class JobEvent {}

class PostJobEvent extends JobEvent {
  final Job job;
  PostJobEvent(this.job);
}

class GetJobsEvent extends JobEvent {
  final String? category;
  final JobStatus? status;
  GetJobsEvent({this.category, this.status});
}

class GetJobDetailsEvent extends JobEvent {
  final String jobId;
  GetJobDetailsEvent(this.jobId);
}

class GetOffersEvent extends JobEvent {
  final String jobId;
  GetOffersEvent(this.jobId);
}

class AcceptOfferEvent extends JobEvent {
  final String offerId;
  AcceptOfferEvent(this.offerId);
}

// States
abstract class JobState {}

class JobInitial extends JobState {}

class JobLoading extends JobState {}

class JobPosted extends JobState {
  final Job job;
  JobPosted(this.job);
}

class JobsLoaded extends JobState {
  final List<Job> jobs;
  JobsLoaded(this.jobs);
}

class JobDetailsLoaded extends JobState {
  final Job job;
  JobDetailsLoaded(this.job);
}

class OffersLoaded extends JobState {
  final List<Offer> offers;
  OffersLoaded(this.offers);
}

class OfferAccepted extends JobState {}

class JobError extends JobState {
  final String message;
  JobError(this.message);
}

// BLoC
class JobBloc extends Bloc<JobEvent, JobState> {
  final PostJobUseCase postJobUseCase;
  final GetJobsUseCase getJobsUseCase;
  final AcceptOfferUseCase acceptOfferUseCase;

  JobBloc({
    required this.postJobUseCase,
    required this.getJobsUseCase,
    required this.acceptOfferUseCase,
  }) : super(JobInitial()) {
    on<PostJobEvent>(_onPostJob);
    on<GetJobsEvent>(_onGetJobs);
    on<AcceptOfferEvent>(_onAcceptOffer);
  }

  Future<void> _onPostJob(PostJobEvent event, Emitter<JobState> emit) async {
    emit(JobLoading());
    try {
      final job = await postJobUseCase(event.job);
      emit(JobPosted(job));
    } catch (e) {
      emit(JobError(e.toString()));
    }
  }

  Future<void> _onGetJobs(GetJobsEvent event, Emitter<JobState> emit) async {
    emit(JobLoading());
    try {
      final jobs = await getJobsUseCase(category: event.category, status: event.status);
      emit(JobsLoaded(jobs));
    } catch (e) {
      emit(JobError(e.toString()));
    }
  }

  Future<void> _onAcceptOffer(AcceptOfferEvent event, Emitter<JobState> emit) async {
    emit(JobLoading());
    try {
      await acceptOfferUseCase(event.offerId);
      emit(OfferAccepted());
    } catch (e) {
      emit(JobError(e.toString()));
    }
  }
}
