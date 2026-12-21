import 'package:weatherapp/domain/entity/condition_entity.dart';

class CurrentEntity {
  num? lastUpdatedEpoch;
  String? lastUpdated;

  num? tempC;
  num? tempF;

  num? isDay;

  ConditionEntity? condition;

  num? windMph;
  num? windKph;

  num? windDegree;

  String? windDir;

  num? pressureMb;
  num? pressureIn;

  num? precipMm;
  num? precipIn;

  num? humidity;
  num? cloud;

  num? feelslikeC;
  num? feelslikeF;

  num? windchillC;
  num? windchillF;

  num? heatindexC;
  num? heatindexF;

  num? dewpointC;
  num? dewpointF;

  num? visKm;
  num? visMiles;

  num? uv;

  num? gustMph;
  num? gustKph;

  num? willItRain;
  num? chanceOfRain;

  num? willItSnow;
  num? chanceOfSnow;

  num? shortRad;
  num? diffRad;
  num? dni;
  num? gti;

  CurrentEntity({
    required this.lastUpdatedEpoch,
    required this.lastUpdated,
    required this.tempC,
    required this.tempF,
    required this.isDay,
    required this.condition,
    required this.windMph,
    required this.windKph,
    required this.windDegree,
    required this.windDir,
    required this.pressureMb,
    required this.pressureIn,
    required this.precipMm,
    required this.precipIn,
    required this.humidity,
    required this.cloud,
    required this.feelslikeC,
    required this.feelslikeF,
    required this.windchillC,
    required this.windchillF,
    required this.heatindexC,
    required this.heatindexF,
    required this.dewpointC,
    required this.dewpointF,
    required this.visKm,
    required this.visMiles,
    required this.uv,
    required this.gustMph,
    required this.gustKph,
    required this.willItRain,
    required this.chanceOfRain,
    required this.willItSnow,
    required this.chanceOfSnow,
    required this.shortRad,
    required this.diffRad,
    required this.dni,
    required this.gti,
  });
}