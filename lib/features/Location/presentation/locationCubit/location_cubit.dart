import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:sakina/features/Location/domain/locationCases/check_permmision.dart';
import 'package:sakina/features/Location/domain/locationCases/check_servises_enabled.dart';
import 'package:sakina/features/Location/domain/locationCases/request_permission.dart';
import 'package:sakina/features/Location/domain/location_entites.dart';
import 'package:sakina/features/Location/domain/location_repo.dart';
import 'package:sakina/features/Location/presentation/locationCubit/location_cubit_states.dart';

class LocationCubit extends Cubit<LocationStatus> {
  LocationCubit({required this._locationRepo}) : super(LocationinitialStatus());
  final LocationRepo _locationRepo;
  late CityLocatedEntity _locatedEntity;
  Future<void> requestLocationPermission() async {
    try {
      bool servises = await CheckServisesEnabledUseCase(
        locationRepo: _locationRepo,
      ).checkServisesEnabled();
      if (!servises) {
        emit(LocationClosedStatus());
        return;
      }
      var permission = await CheckLocationPermmisionUseCase(
        locationRepo: _locationRepo,
      ).getCheckLocationPermission();
      emit(LocationloadingStatus());

      if (permission == LocationPermission.unableToDetermine) {
        emit(LocationClosedStatus());
        return;
      }

      if (permission == LocationPermission.denied) {
        permission = await LocationPermmisionUseCase(
          locationRepo: _locationRepo,
        ).requestLocationPermission();
      }

      if (permission == LocationPermission.whileInUse) {
        permission = await LocationPermmisionUseCase(
          locationRepo: _locationRepo,
        ).requestLocationPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        emit(LocationPermissionDenyedStatus());
        return;
      }
      if (permission == LocationPermission.always) {
        emit(LocationPermissionDenyedStatus());
        return;
      }
    } on Exception catch (e) {
      emit(LocationErrorStatus(error: e.toString()));
    }
  }

  Future<bool> openLocationSettings() async {
    return await _locationRepo.openLocationSettings();
  }

  Future<bool> openSettingsApp() async {
    return await _locationRepo.openSettingsApp();
  }

  getCurrentLocation() async {
    try {
      final position = await _locationRepo.getCurrentLocation();
      print(position.longitude);
      print(position.latitude);
      emit(Locationdetails());
    } catch (e) {
      emit(LocationErrorStatus(error: e.toString()));
    }
  }

  // Future<void> getLocationDetails() async {
  //   try {
  //     var position = await getCurrentLocation();
  //     if (position != null) {
  //       await _locationRepo.getDetailsofCurrentLocation(
  //         longitude: position.longitude,
  //         latitude: position.latitude,
  //       );
  //     }
  //
  //   } catch (e) {
  //     emit(LocationErrorStatus(error: e.toString()));
  //   }
  // }

  set setlocationMOdel(CityLocatedEntity city) {
    _locatedEntity = city;
  }

  CityLocatedEntity get cityModel => _locatedEntity;
}
