import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:sakina/features/Location/domain/locationCases/check_permmision.dart';
import 'package:sakina/features/Location/domain/locationCases/check_servises_enabled.dart';
import 'package:sakina/features/Location/domain/locationCases/request_permission.dart';
import 'package:sakina/features/Location/domain/location_repo.dart';
import 'package:sakina/features/Location/presentation/locationCubit/location_cubit_states.dart';

class LocationCubit extends Cubit<LocationStatus> {
  LocationCubit({required this._locationRepo}) : super(LocationStatus.initial);
  final LocationRepo _locationRepo;

  Future<bool> requestLocationPermission() async {
    bool servises = await CheckServisesEnabledUseCase(
      locationRepo: _locationRepo,
    ).checkServisesEnabled();
    if (!servises) {
      emit(LocationStatus.closed);
      return false;
    }
    var permission = await CheckLocationPermmisionUseCase(
      locationRepo: _locationRepo,
    ).getCheckLocationPermission();
    //emit(LocationStatus.loading);

    if (permission == LocationPermission.unableToDetermine) {
      emit(LocationStatus.permissionNotDetermine);
      return false;
    }

    if (permission == LocationPermission.denied) {
      permission = await LocationPermmisionUseCase(locationRepo: _locationRepo)
          .requestLocationPermission();

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        emit(LocationStatus.permissionDenied);
        return false;
      }
    }
    emit(LocationStatus.permissionGranted);
    return true;
  }

  Future<bool> openAppSettings() async {
    return await _locationRepo.openLocationSettings();
  }

  getCurrentLocation() async {
    var position = await _locationRepo.getCurrentPosition() as Position;
    return position;
  }
}
