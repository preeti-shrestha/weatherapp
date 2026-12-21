import 'package:weatherapp/domain/entity/current_weather_response_entity.dart';
import 'package:weatherapp/domain/entity/forecastday_entity.dart';
import 'package:weatherapp/domain/entity/search_entity.dart';

abstract class WeatherRepository {
  Future<CurrentWeatherResponseEntity?> getCurrentWeather(String city);
  Future<List<ForecastdayEntity>?> getForecast(String city,int days);
  Future<List<SearchEntity>> searchRegion(String city);
}