// enum LocationStatus {
//   initial,
//   closed,
//   loading,
//   permissionGranted,
//   permissionDenied,
//   permissionNotDetermine,
//   error
// }
abstract class LocationStatus {}

class LocationinitialStatus extends LocationStatus {}

class LocationClosedStatus extends LocationStatus {}

class LocationloadingStatus extends LocationStatus {}

class LocationPermissionGrantedStatus extends LocationStatus {}

class LocationPermissionDenyedStatus extends LocationStatus {}

class Locationdetails extends LocationStatus {}

class LocationPermissionNotDetermineStatus extends LocationStatus {}

class LocationErrorStatus extends LocationStatus {
  final String error;

  new({required this.error});
}
