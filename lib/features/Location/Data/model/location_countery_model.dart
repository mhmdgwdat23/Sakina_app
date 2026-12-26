import 'package:sakina/features/Location/domain/location_entites.dart';

class CityLocatedModel extends CityLocatedEntity {
  CityLocatedModel({
    required super.cityName,
    required super.countryName,
    required super.longtute,
    required super.latitute,
  });

  factory CityLocatedModel.fromjsonlocation(json) {
    return CityLocatedModel(
      cityName: json[0],
      countryName: json[1],
      longtute: json[2],
      latitute: json[3],
    );
  }
}
