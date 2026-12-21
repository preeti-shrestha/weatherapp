import 'package:weatherapp/domain/entity/location_entity.dart';

class LocationModel extends LocationEntity{
  LocationModel({
    required super.name,
    required super.region,
    required super.country,
    required super.lat,
    required super.lon,
    required super.tzId,
    required super.localtimeEpoch,
    required super.localtime,
  });

  factory LocationModel.fromJson(Map<String, dynamic> json)=>LocationModel(
    name : json['name'],
    region : json['region'],
    country : json['country'],
    lat : json['lat'],
    lon : json['lon'],
    tzId : json['tz_id'],
    localtimeEpoch : json['localtime_epoch'],
    localtime : json['localtime'],
  );
}