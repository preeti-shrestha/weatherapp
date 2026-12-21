import 'package:provider/provider.dart';
import 'package:weatherapp/domain/entity/search_entity.dart';
import 'package:flutter/material.dart';
import 'package:weatherapp/presentation/provider/weather/weather_provider.dart';

class WeatherScreen extends StatefulWidget {
  final SearchEntity item;
  const WeatherScreen({super.key,required this.item});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  @override
  void initState() {
    Future.microtask((){
      context.read<WeatherProvider>().getCurrentWeather(widget.item.name??'');
    });
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    final provider=context.watch<WeatherProvider>();
    return Scaffold(
      appBar: AppBar(
        title: Text('Location Details'),
      ),
      body: provider.loading
          ? Center(child: CircularProgressIndicator())
          : Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          spacing: 10,
          children: [
            ListTile(
              title: Text('Name'),
              trailing: Text(
                provider.locationEntity?.name ?? 'Not Available',
              ),
            ),
            ListTile(
              title: Text('Region'),
              trailing: Text(
                provider.locationEntity?.region ?? 'Not Available',
              ),
            ),
            ListTile(
              title: Text('Country'),
              trailing: Text(
                provider.locationEntity?.country ?? 'Not Available',
              ),
            ),
            Divider(),
            ListTile(
              title: Text('Temperature (Celsius)'),
              trailing: Text(
                provider.currentEntity?.tempC.toString() ??
                    'Not Available',
              ),
            ),
            ListTile(
              title: Text('Condition'),
              trailing: Text(
                provider.currentEntity?.condition?.text ??
                    'Not Available',
              ),
              leading: Image.network(
                provider.currentEntity?.condition?.icon?.replaceFirst(
                  '//',
                  'https://',
                ) ??'',
              ),
              subtitle: Text(
                provider.currentEntity?.condition?.code.toString() ??
                    'Not Available',
              ),
            ),
            ListTile(
              title: Text('Wind Speed (kph)'),
              trailing: Text(provider.currentEntity?.windKph.toString()??''),
            ),
            ListTile(
              title: Text('Wind Speed (kph)'),
              trailing: Text(provider.currentEntity?.cloud.toString()??''),
            ),
          ],
        ),
      ),
    );
  }
}
