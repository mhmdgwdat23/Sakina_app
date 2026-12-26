import 'package:sakina/features/Location/domain/location_repo.dart';

class CheckServisesEnabledUseCase {
  final LocationRepo _locationRepo;

  new({required this._locationRepo});

  Future<bool> checkServisesEnabled() async {
    return await _locationRepo.checkserviceEnabled();
  }
}
