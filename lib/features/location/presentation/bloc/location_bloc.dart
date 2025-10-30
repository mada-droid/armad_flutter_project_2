import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/location.dart';
import '../../domain/entities/nearby_handyman.dart';
import '../../domain/usecases/get_current_location_usecase.dart';
import '../../domain/usecases/get_nearby_handymen_usecase.dart';

// Events
abstract class LocationEvent {}

class GetCurrentLocationEvent extends LocationEvent {}

class GetNearbyHandymenEvent extends LocationEvent {
  final double latitude;
  final double longitude;
  final double radiusKm;

  GetNearbyHandymenEvent(this.latitude, this.longitude, this.radiusKm);
}

// States
abstract class LocationState {}

class LocationInitial extends LocationState {}

class LocationLoading extends LocationState {}

class LocationLoaded extends LocationState {
  final UserLocation location;
  LocationLoaded(this.location);
}

class NearbyHandymenLoaded extends LocationState {
  final UserLocation location;
  final List<NearbyHandyman> handymen;
  NearbyHandymenLoaded(this.location, this.handymen);
}

class LocationError extends LocationState {
  final String message;
  LocationError(this.message);
}

// BLoC
class LocationBloc extends Bloc<LocationEvent, LocationState> {
  final GetCurrentLocationUseCase getCurrentLocationUseCase;
  final GetNearbyHandymenUseCase getNearbyHandymenUseCase;

  LocationBloc({
    required this.getCurrentLocationUseCase,
    required this.getNearbyHandymenUseCase,
  }) : super(LocationInitial()) {
    on<GetCurrentLocationEvent>(_onGetCurrentLocation);
    on<GetNearbyHandymenEvent>(_onGetNearbyHandymen);
  }

  Future<void> _onGetCurrentLocation(
    GetCurrentLocationEvent event,
    Emitter<LocationState> emit,
  ) async {
    emit(LocationLoading());
    try {
      final location = await getCurrentLocationUseCase();
      emit(LocationLoaded(location));
    } catch (e) {
      emit(LocationError(e.toString()));
    }
  }

  Future<void> _onGetNearbyHandymen(
    GetNearbyHandymenEvent event,
    Emitter<LocationState> emit,
  ) async {
    emit(LocationLoading());
    try {
      final handymen = await getNearbyHandymenUseCase(
        event.latitude,
        event.longitude,
        event.radiusKm,
      );
      final location = UserLocation(
        latitude: event.latitude,
        longitude: event.longitude,
        timestamp: DateTime.now(),
          address: 'unKnown Adress',
      );
      emit(NearbyHandymenLoaded(location, handymen));
    } catch (e) {
      emit(LocationError(e.toString()));
    }
  }
}