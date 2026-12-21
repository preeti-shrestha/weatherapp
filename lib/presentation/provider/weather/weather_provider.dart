import 'package:flutter/cupertino.dart';
import 'package:weatherapp/domain/entity/current_entity.dart';
import 'package:weatherapp/domain/entity/current_weather_response_entity.dart';
import 'package:weatherapp/domain/entity/location_entity.dart';
import 'package:weatherapp/domain/usecase/get_current_weather.dart';

class WeatherProvider with ChangeNotifier{
  GetCurrentWeather getCurrentWeatherUseCase;
  LocationEntity? locationEntity;
  CurrentEntity? currentEntity;
  bool loading=true;
  WeatherProvider(this.getCurrentWeatherUseCase);
  Future<void> getCurrentWeather(String city) async{
    loading=true;
    notifyListeners();
    CurrentWeatherResponseEntity? res= await getCurrentWeatherUseCase(city);
    print(res);
    if(res!=null){
      locationEntity=res.location;
      currentEntity=res.current;
    }
    loading=false;
    notifyListeners();
  }
}