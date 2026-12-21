import 'package:weatherapp/domain/entity/forecastday_entity.dart';
import 'package:weatherapp/domain/repository/weather_repository.dart';

class GetForecast {
  final WeatherRepository repository;
  GetForecast(this.repository);
  Future<List<ForecastdayEntity>?> call(String city, int days) async{
    return await repository.getForecast(city,days);
  }
}