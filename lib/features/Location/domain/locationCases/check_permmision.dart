import 'package:geolocator/geolocator.dart';
import 'package:sakina/features/Location/domain/location_repo.dart';

class CheckLocationPermmisionUseCase {
  LocationRepo _locationRepo;
  new({required this._locationRepo});

  Future<LocationPermission> getCheckLocationPermission() async {
    return await _locationRepo.checkPermission();
  }
}
