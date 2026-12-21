import 'package:weatherapp/domain/entity/current_weather_response_entity.dart';
import 'package:weatherapp/domain/repository/weather_repository.dart';

class GetCurrentWeather {
  final WeatherRepository repository;
  GetCurrentWeather(this.repository);
  Future<CurrentWeatherResponseEntity?> call(String city) async{
    return await repository.getCurrentWeather(city);
  }
}