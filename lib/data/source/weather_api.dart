import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:weatherapp/data/model/current_weather_response_model.dart';
import 'package:weatherapp/data/model/forecastday_model.dart';
import 'package:weatherapp/data/model/search_model.dart';
class WeatherApi {
  String baseUrl= 'http://api.weatherapi.com/v1';
  Future<CurrentWeatherResponseModel?> getCurrentWeather(String city) async{
    try{
      final response=await http.get(
        Uri.parse('$baseUrl/current.json?key=7191d502f97a4ddeb0f84319260506&q=$city&days=1&aqi=no&alerts=no'),
      );
      final data=jsonDecode(response.body);
      CurrentWeatherResponseModel currResponse = CurrentWeatherResponseModel.fromJson(data);
      return currResponse;
    }catch(e){
      print(e);
    }
    return null;
  }

  Future<List<ForecastdayModel>> getForecast(String city, int days) async{
    try{
      final response=await http.get(
        Uri.parse('$baseUrl/forecast.json?key=7191d502f97a4ddeb0f84319260506&q=$city&days=$days&aqi=no&alerts=no'),
      );
      final data=jsonDecode(response.body);
      List dataList=data['forecast']['forecastday'];
      List<ForecastdayModel> forecastDays = dataList.map(
          (e)=>ForecastdayModel.fromJson(e)
      ).toList();
      return forecastDays;
    }catch(e){
      print(e);
    }
    return [];
  }

  Future<List<SearchModel>> searchRegion(String city) async{
    try{
      final response=await http.get(
        Uri.parse('$baseUrl/search.json?key=7191d502f97a4ddeb0f84319260506&q=$city')
      );
      List data=jsonDecode(response.body);
      List<SearchModel> items=data.map(
        (e)=>SearchModel.fromJson(e)
      ).toList();
      return items;
    }catch(e){
      print(e);
    }
    return [];
  }
}