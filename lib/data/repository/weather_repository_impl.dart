import 'package:weatherapp/data/source/weather_api.dart';
import 'package:weatherapp/domain/entity/current_weather_response_entity.dart';
import 'package:weatherapp/domain/entity/forecastday_entity.dart';
import 'package:weatherapp/domain/entity/search_entity.dart';
import 'package:weatherapp/domain/repository/weather_repository.dart';

class WeatherRepositoryImpl implements WeatherRepository {
  WeatherApi api;
  WeatherRepositoryImpl(this.api);
  @override
  Future<CurrentWeatherResponseEntity?> getCurrentWeather(String city) async {
    return api.getCurrentWeather(city);
  }

  Future<List<ForecastdayEntity>>  getForecast(String city,int days) async{
    return await api.getForecast(city, days);
  }

  Future<List<SearchEntity>> searchRegion(String city) async{
    return await api.searchRegion(city);
  }
}