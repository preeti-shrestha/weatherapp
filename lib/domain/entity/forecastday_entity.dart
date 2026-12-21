import 'package:weatherapp/domain/entity/astro_entity.dart';
import 'package:weatherapp/domain/entity/day_entity.dart';
import 'package:weatherapp/domain/entity/hour_entity.dart';

class ForecastdayEntity {
  String? date;
  num? dateEpoch;
  DayEntity? day;
  AstroEntity? astro;
  List<HourEntity>? hour;

  ForecastdayEntity({
    required this.date,
    required this.dateEpoch,
    required this.day,
    required this.astro,
    required this.hour
  });
}