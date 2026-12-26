import 'package:sakina/features/Location/domain/location_repo.dart';

class OpenSettingAppUseCase {
  LocationRepo _locationRepo;

  new({required this._locationRepo});
  Future<bool> OpenSettingApp() async {
    return await _locationRepo.openLocationSettings();
  }
}
