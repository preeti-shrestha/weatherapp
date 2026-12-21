import 'package:weatherapp/data/model/current_model.dart';
import 'package:weatherapp/data/model/forecast_model.dart';
import 'package:weatherapp/data/model/location_model.dart';
import 'package:weatherapp/domain/entity/current_weather_response_entity.dart';

class CurrentWeatherResponseModel extends CurrentWeatherResponseEntity{

  CurrentWeatherResponseModel({
    required super.location,
    required super.current,
  });

  factory CurrentWeatherResponseModel.fromJson(Map<String, dynamic> json) =>CurrentWeatherResponseModel(
    location : json['location'] != null
        ? LocationModel.fromJson(json['location'])
        : null,
    current : json['current'] != null
        ? CurrentModel.fromJson(json['current'])
        : null,
  );
}








