import 'package:weatherapp/data/model/astro_model.dart';
import 'package:weatherapp/data/model/day_model.dart';
import 'package:weatherapp/data/model/hour_model.dart';
import 'package:weatherapp/domain/entity/forecastday_entity.dart';

class ForecastdayModel extends ForecastdayEntity {
  ForecastdayModel({
    required super.date,
    required super.dateEpoch,
    required super.day,
    required super.astro,
    required super.hour,
  });

  factory ForecastdayModel.fromJson(
    Map<String, dynamic> json,
  ) => ForecastdayModel(
    date: json['date'],
    dateEpoch: json['date_epoch'],
    day: json['day'] != null
        ? DayModel.fromJson(json['day'])
        : null,
    astro: json['astro'] != null
        ? AstroModel.fromJson(json['astro'])
        : null,
    hour: json['hour'] != null
        ? List<HourModel>.from(json['hour'].map((hr) => HourModel.fromJson(hr)))
        : [],
  );
}
