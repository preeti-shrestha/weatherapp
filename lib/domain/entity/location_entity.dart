class LocationEntity {
  String? name;
  String? region;
  String? country;

  num? lat;
  num? lon;

  String? tzId;

  num? localtimeEpoch;

  String? localtime;

  LocationEntity({
    required this.name,
    required this.region,
    required this.country,
    required this.lat,
    required this.lon,
    required this.tzId,
    required this.localtimeEpoch,
    required this.localtime,
  });
}