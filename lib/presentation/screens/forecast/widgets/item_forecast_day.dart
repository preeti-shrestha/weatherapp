import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:weatherapp/domain/entity/forecastday_entity.dart';
import 'package:weatherapp/presentation/screens/forecast/widgets/item_hourly_update.dart';

class ItemForecastDay extends StatefulWidget {
  final ForecastdayEntity forecastdayEntity;
  const ItemForecastDay({super.key, required this.forecastdayEntity});

  @override
  State<ItemForecastDay> createState() => _ItemForecastDayState();
}

class _ItemForecastDayState extends State<ItemForecastDay> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8),
      child: Column(
        children: [
          ListTile(
            tileColor: Colors.white54,
            title: Text('Date: '),
            trailing: Text(widget.forecastdayEntity.date??''),
          ),
          ListTile(
            tileColor: Colors.white70,
            title: Text('Condition: '),
            trailing: Text(widget.forecastdayEntity.day?.condition?.text??''),
            leading: Image.network(
              widget.forecastdayEntity.day?.condition?.icon?.replaceFirst('//', 'https://')??''
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: ListTile(
                  tileColor: Colors.white70,
                  title: Text('Min Temp'),
                  subtitle: Text(
                      '${widget.forecastdayEntity.day?.mintempC?.toString()??''}'
                      ' *C | '
                      '${widget.forecastdayEntity.day?.mintempF?.toString()??''}'
                      '*F'
                  ),
                ),
              ),
              Expanded(
                child: ListTile(
                  tileColor: Colors.white70,
                  title: Text('Max Temp'),
                  subtitle: Text(
                      '${widget.forecastdayEntity.day?.maxtempC?.toString()??''}'
                          ' *C | '
                          '${widget.forecastdayEntity.day?.maxtempF?.toString()??''}'
                          '*F'
                  ),
                ),
              ),
            ],
          ),
          ListTile(
            tileColor: Colors.white70,
            title: Text('Sunrise : '),
            trailing: Text(widget.forecastdayEntity.astro?.sunrise?.toString()??''),
          ),
          ListTile(
            tileColor: Colors.white70,
            title: Text('Sunset : '),
            trailing: Text(widget.forecastdayEntity.astro?.sunset?.toString()??''),
          ),
          Divider(),
          SizedBox(
            height: 100,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                for(var hour in widget.forecastdayEntity.hour??[])
                  ItemHourlyUpdate(hourEntity: hour)
              ],
            ),
          ),
          Divider()
        ],
      ),
    );
  }
}
