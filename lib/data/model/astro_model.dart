import 'package:weatherapp/domain/entity/astro_entity.dart';

class AstroModel extends AstroEntity {
  AstroModel({
    required super.sunrise,
    required super.sunset,
    required super.moonrise,
    required super.moonset,
    required super.moonPhase,
    required super.moonIllumination,
    required super.isMoonUp,
    required super.isSunUp,
  });

  factory AstroModel.fromJson(Map<String, dynamic> json)=>AstroModel(
    sunrise : json['sunrise'],
    sunset : json['sunset'],
    moonrise: json['moonrise'],
    moonset : json['moonset'],
    moonPhase : json['moon_phase'],
    moonIllumination : json['moon_illumination'],
    isMoonUp : json['is_moon_up'],
    isSunUp : json['is_sun_up'],
  );
}
