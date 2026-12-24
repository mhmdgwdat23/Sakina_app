import 'package:geolocator/geolocator.dart';
import 'package:sakina/features/Location/domain/location_repo.dart';

class GetCurrentLocationUseCase {
  final LocationRepo _locationRepo;

  new({required this._locationRepo});
  Future<Position> getCurrentLocation() async {
    return await _locationRepo.getCurrentPosition();
  }
}
