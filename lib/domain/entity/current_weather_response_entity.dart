import 'package:weatherapp/domain/entity/current_entity.dart';
import 'package:weatherapp/domain/entity/forecast_entity.dart';
import 'package:weatherapp/domain/entity/location_entity.dart';

class CurrentWeatherResponseEntity {
  LocationEntity? location;
  CurrentEntity? current;

  CurrentWeatherResponseEntity({
    required this.location,
    required this.current,
  });
}