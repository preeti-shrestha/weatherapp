import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weatherapp/presentation/provider/forecast/forecast_provider.dart';
import 'package:weatherapp/presentation/provider/home/home_provider.dart';
import 'package:weatherapp/presentation/provider/main_provider.dart';
import 'package:weatherapp/presentation/screens/forecast/forecast_screen.dart';
import 'package:weatherapp/presentation/screens/home/home_screen.dart';
import 'package:weatherapp/presentation/screens/search/search_screen.dart';
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {

  List<Widget> widgets=[
    HomeScreen(),
    SearchScreen(),
    ForecastScreen(),
  ];
  List<String> appBarTitle=[
    'Home',
    'Search',
    'Forecast',
  ];


  @override
  Widget build(BuildContext context) {
    final provider=context.watch<MainProvider>();
    return Scaffold(
      appBar: AppBar(
        title: Text(appBarTitle[provider.currentIndex]),
      ),
      body: widgets[provider.currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        onTap: (index){
          provider.changeIndex(index);
        },
        currentIndex: provider.currentIndex,
          items: [
            BottomNavigationBarItem(
                icon: Icon(Icons.home_rounded),
              label: 'Home'
            ),
            BottomNavigationBarItem(
                icon: Icon(Icons.search_rounded),
              label: 'Search'
            ),
            BottomNavigationBarItem(
                icon: Icon(Icons.wb_cloudy_rounded),
              label: 'Forecast'
            ),
          ]
      ),
    );
  }
}
