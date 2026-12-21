import 'package:weatherapp/domain/entity/condition_entity.dart';

class DayEntity {
  num? maxtempC;
  num? maxtempF;

  num? mintempC;
  num? mintempF;

  num? avgtempC;
  num? avgtempF;

  num? maxwindMph;
  num? maxwindKph;

  num? totalprecipMm;
  num? totalprecipIn;

  num? totalsnowCm;

  num? avgvisKm;
  num? avgvisMiles;

  num? avghumidity;

  num? dailyWillItRain;
  num? dailyChanceOfRain;

  num? dailyWillItSnow;
  num? dailyChanceOfSnow;

  ConditionEntity? condition;

  num? uv;

  DayEntity({
    required this.maxtempC,
    required this.maxtempF,
    required this.mintempC,
    required this.mintempF,
    required this.avgtempC,
    required this.avgtempF,
    required this.maxwindMph,
    required this.maxwindKph,
    required this.totalprecipMm,
    required this.totalprecipIn,
    required this.totalsnowCm,
    required this.avgvisKm,
    required this.avgvisMiles,
    required this.avghumidity,
    required this.dailyWillItRain,
    required this.dailyChanceOfRain,
    required this.dailyWillItSnow,
    required this.dailyChanceOfSnow,
    required this.condition,
    required this.uv,
  });
}