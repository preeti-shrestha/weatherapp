import 'package:weatherapp/data/model/forecastday_model.dart';
import 'package:weatherapp/domain/entity/forecast_entity.dart';

class ForecastModel extends ForecastEntity {

  ForecastModel({required super.forecastday});

  factory ForecastModel.fromJson(Map<String, dynamic> json) => ForecastModel(
    forecastday: json['forecastday'] != null
      ? List<ForecastdayModel>.from(
        json['forecastday'].map(
            (fcday)=>ForecastdayModel.fromJson(fcday)
        ),
      ):[],
  );
}
