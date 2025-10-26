import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/user_profile.dart';
import '../../domain/entities/portfolio_item.dart' as portfolio;
import '../../domain/usecases/get_user_profile_usecase.dart';
import '../../domain/usecases/update_profile_usecase.dart';
import '../../domain/usecases/upload_profile_image_usecase.dart';

// Events
abstract class UserEvent {}

class LoadUserProfileEvent extends UserEvent {
  final String userId;
  LoadUserProfileEvent(this.userId);
}

class UpdateProfileEvent extends UserEvent {
  final UserProfile profile;
  UpdateProfileEvent(this.profile);
}

class UploadProfileImageEvent extends UserEvent {
  final String imagePath;
  UploadProfileImageEvent(this.imagePath);
}

class LoadPortfolioEvent extends UserEvent {
  final String userId;
  LoadPortfolioEvent(this.userId);
}

// States
abstract class UserState {}

class UserInitial extends UserState {}

class UserLoading extends UserState {}

class UserProfileLoaded extends UserState {
  final UserProfile profile;
  UserProfileLoaded(this.profile);
}

class ProfileUpdated extends UserState {
  final UserProfile profile;
  ProfileUpdated(this.profile);
}

class ProfileImageUploaded extends UserState {
  final String imageUrl;
  ProfileImageUploaded(this.imageUrl);
}

class PortfolioLoaded extends UserState {
  final List<portfolio.PortfolioItem> items;
  PortfolioLoaded(this.items);
}

class UserError extends UserState {
  final String message;
  UserError(this.message);
}

// BLoC implementation stays the same...
// BLoC
class UserBloc extends Bloc<UserEvent, UserState> {
  final GetUserProfileUseCase getUserProfileUseCase;
  final UpdateProfileUseCase updateProfileUseCase;
  final UploadProfileImageUseCase uploadProfileImageUseCase;

  UserBloc({
    required this.getUserProfileUseCase,
    required this.updateProfileUseCase,
    required this.uploadProfileImageUseCase,
  }) : super(UserInitial()) {
    on<LoadUserProfileEvent>(_onLoadUserProfile);
    on<UpdateProfileEvent>(_onUpdateProfile);
    on<UploadProfileImageEvent>(_onUploadProfileImage);
  }

  Future<void> _onLoadUserProfile(
    LoadUserProfileEvent event,
    Emitter<UserState> emit,
  ) async {
    emit(UserLoading());
    try {
      final profile = await getUserProfileUseCase(event.userId);
      emit(UserProfileLoaded(profile));
    } catch (e) {
      emit(UserError(e.toString()));
    }
  }

  Future<void> _onUpdateProfile(
    UpdateProfileEvent event,
    Emitter<UserState> emit,
  ) async {
    emit(UserLoading());
    try {
      final profile = await updateProfileUseCase(event.profile);
      emit(ProfileUpdated(profile));
    } catch (e) {
      emit(UserError(e.toString()));
    }
  }

  Future<void> _onUploadProfileImage(
    UploadProfileImageEvent event,
    Emitter<UserState> emit,
  ) async {
    emit(UserLoading());
    try {
      final imageUrl = await uploadProfileImageUseCase(event.imagePath);
      emit(ProfileImageUploaded(imageUrl));
    } catch (e) {
      emit(UserError(e.toString()));
    }
  }
}



