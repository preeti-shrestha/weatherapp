import 'package:weatherapp/data/model/condition_model.dart';
import 'package:weatherapp/domain/entity/day_entity.dart';

class DayModel extends DayEntity{
  DayModel({
    required super.maxtempC,
    required super.maxtempF,
    required super.mintempC,
    required super.mintempF,
    required super.avgtempC,
    required super.avgtempF,
    required super.maxwindMph,
    required super.maxwindKph,
    required super.totalprecipMm,
    required super.totalprecipIn,
    required super.totalsnowCm,
    required super.avgvisKm,
    required super.avgvisMiles,
    required super.avghumidity,
    required super.dailyWillItRain,
    required super.dailyChanceOfRain,
    required super.dailyWillItSnow,
    required super.dailyChanceOfSnow,
    required super.condition,
    required super.uv,
  });

  factory DayModel.fromJson(Map<String, dynamic> json) =>DayModel(
    maxtempC : json['maxtemp_c'],
    maxtempF : json['maxtemp_f'],
    mintempC : json['mintemp_c'],
    mintempF : json['mintemp_f'],
    avgtempC : json['avgtemp_c'],
    avgtempF : json['avgtemp_f'],
    maxwindMph : json['maxwind_mph'],
    maxwindKph : json['maxwind_kph'],
    totalprecipMm : json['totalprecip_mm'],
    totalprecipIn : json['totalprecip_in'],
    totalsnowCm : json['totalsnow_cm'],
    avgvisKm : json['avgvis_km'],
    avgvisMiles : json['avgvis_miles'],
    avghumidity : json['avghumidity'],
    dailyWillItRain : json['daily_will_it_rain'],
    dailyChanceOfRain : json['daily_chance_of_rain'],
    dailyWillItSnow : json['daily_will_it_snow'],
    dailyChanceOfSnow : json['daily_chance_of_snow'],
    condition : json['condition'] != null
        ? new ConditionModel.fromJson(json['condition'])
        : null,
    uv : json['uv'],
  );
}
