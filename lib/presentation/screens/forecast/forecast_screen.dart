import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weatherapp/presentation/provider/forecast/forecast_provider.dart';
import 'package:weatherapp/presentation/screens/forecast/widgets/item_forecast_day.dart';

class ForecastScreen extends StatefulWidget {
  final String cityName="Dhading";
  final int forecastDays=7;
  const ForecastScreen({super.key});

  @override
  State<ForecastScreen> createState() => _ForecastScreenState();
}

class _ForecastScreenState extends State<ForecastScreen> {
  @override
  void initState() {
    Future.microtask((){
      context.read<ForecastProvider>().getForecast(widget.cityName, widget.forecastDays);
    });
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    final provider=context.watch<ForecastProvider>();
    return provider.loading
      ? Center(child: CircularProgressIndicator())
      : ListView(
          children: [
            for(var day in provider.forecastDays)
              ItemForecastDay(forecastdayEntity: day),
          ],
      );
  }
}
