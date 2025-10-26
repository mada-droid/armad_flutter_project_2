import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/review.dart';
import '../../domain/usecases/submit_review_usecase.dart';
import '../../domain/usecases/get_reviews_usecase.dart';

// Events
abstract class ReviewEvent {}

class SubmitReviewEvent extends ReviewEvent {
  final Review review;
  SubmitReviewEvent(this.review);
}

class GetReviewsEvent extends ReviewEvent {
  final String userId;
  GetReviewsEvent(this.userId);
}

// States
abstract class ReviewState {}

class ReviewInitial extends ReviewState {}

class ReviewLoading extends ReviewState {}

class ReviewSubmitted extends ReviewState {}

class ReviewsLoaded extends ReviewState {
  final List<Review> reviews;
  ReviewsLoaded(this.reviews);
}

class ReviewError extends ReviewState {
  final String message;
  ReviewError(this.message);
}

// BLoC
class ReviewBloc extends Bloc<ReviewEvent, ReviewState> {
  final SubmitReviewUseCase submitReviewUseCase;
  final GetReviewsUseCase getReviewsUseCase;

  ReviewBloc({
    required this.submitReviewUseCase,
    required this.getReviewsUseCase,
  }) : super(ReviewInitial()) {
    on<SubmitReviewEvent>(_onSubmitReview);
    on<GetReviewsEvent>(_onGetReviews);
  }

  Future<void> _onSubmitReview(
    SubmitReviewEvent event,
    Emitter<ReviewState> emit,
  ) async {
    emit(ReviewLoading());
    try {
      await submitReviewUseCase(event.review);
      emit(ReviewSubmitted());
    } catch (e) {
      emit(ReviewError(e.toString()));
    }
  }

  Future<void> _onGetReviews(
    GetReviewsEvent event,
    Emitter<ReviewState> emit,
  ) async {
    emit(ReviewLoading());
    try {
      final reviews = await getReviewsUseCase(event.userId);
      emit(ReviewsLoaded(reviews));
    } catch (e) {
      emit(ReviewError(e.toString()));
    }
  }
}