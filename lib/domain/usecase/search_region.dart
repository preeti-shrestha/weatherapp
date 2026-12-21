import 'package:weatherapp/domain/entity/search_entity.dart';
import 'package:weatherapp/domain/repository/weather_repository.dart';

class SearchRegion {
  WeatherRepository weatherRepository;
  SearchRegion(this.weatherRepository);
  Future<List<SearchEntity>> call(String city) async{
    return await weatherRepository.searchRegion(city);
  }
}