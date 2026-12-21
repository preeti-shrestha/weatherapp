import 'package:weatherapp/domain/entity/search_entity.dart';

class SearchModel extends SearchEntity{
  SearchModel({
    required super.id,
    required super.name,
    required super.region,
    required super.country,
    required super.lat,
    required super.lon,
    required super.url,
  });
  factory SearchModel.fromJson(Map<String,dynamic> json)=>SearchModel(
      id: json['id'],
      name: json['name'],
      region: json['region'],
      country: json['country'],
      lat: json['lat'],
      lon: json['lon'],
      url: json['url']
  );
}