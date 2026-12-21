import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weatherapp/data/repository/weather_repository_impl.dart';
import 'package:weatherapp/data/source/weather_api.dart';
import 'package:weatherapp/domain/repository/weather_repository.dart';
import 'package:weatherapp/domain/usecase/get_current_weather.dart';
import 'package:weatherapp/domain/usecase/get_forecast.dart';
import 'package:weatherapp/domain/usecase/search_region.dart';
import 'package:weatherapp/presentation/provider/forecast/forecast_provider.dart';
import 'package:weatherapp/presentation/provider/home/home_provider.dart';
import 'package:weatherapp/presentation/provider/main_provider.dart';
import 'package:weatherapp/presentation/provider/search/search_provider.dart';
import 'package:weatherapp/presentation/provider/weather/weather_provider.dart';
import 'package:weatherapp/presentation/screens/main/main_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [

        ChangeNotifierProvider(create: (context) => MainProvider()),

        Provider<WeatherApi>(create: (context) => WeatherApi()),
        Provider<WeatherRepository>(
          create: (context) =>
              WeatherRepositoryImpl(context.read<WeatherApi>()),
        ),

        Provider<GetCurrentWeather>(
          create: (context) =>
              GetCurrentWeather(context.read<WeatherRepository>()),
        ),
        ChangeNotifierProvider(
          create: (context) =>
              HomeProvider(context.read<GetCurrentWeather>()),
        ),
        ChangeNotifierProvider(
          create: (context) =>
              WeatherProvider(context.read<GetCurrentWeather>()),
        ),

        Provider<GetForecast>(
          create: (context) =>
              GetForecast(context.read<WeatherRepository>()),
        ),
        ChangeNotifierProvider(
          create: (context) =>
              ForecastProvider(context.read<GetForecast>()),
        ),

        Provider<SearchRegion>(
          create: (context) =>
              SearchRegion(context.read<WeatherRepository>()),
        ),
        ChangeNotifierProvider(
          create: (context) =>
              SearchProvider(context.read<SearchRegion>()),
        ),

      ],
      child: MaterialApp(debugShowCheckedModeBanner: false, home: MainScreen()),
    );
  }
}
