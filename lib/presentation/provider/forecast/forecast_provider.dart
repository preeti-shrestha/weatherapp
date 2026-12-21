import 'package:flutter/cupertino.dart';
import 'package:weatherapp/domain/entity/forecastday_entity.dart';
import 'package:weatherapp/domain/usecase/get_forecast.dart';

class ForecastProvider with ChangeNotifier{
  GetForecast getForecastUseCase;
  List<ForecastdayEntity> forecastDays=[];
  bool loading = false;

  ForecastProvider(this.getForecastUseCase);
  Future<void> getForecast(String city,int days) async{
    loading = true;
    notifyListeners();
    final res=await getForecastUseCase(city,days);
    if(res!=null){
      forecastDays=res;
    }
    loading=false;
    notifyListeners();
  }
}