import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:weatherapp/domain/entity/hour_entity.dart';

class ItemHourlyUpdate extends StatefulWidget {
  final HourEntity hourEntity;
  const ItemHourlyUpdate({super.key, required this.hourEntity});

  @override
  State<ItemHourlyUpdate> createState() => _ItemHourlyUpdateState();
}

class _ItemHourlyUpdateState extends State<ItemHourlyUpdate> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 50,
      child: Column(
        children: [
          Text(
            widget.hourEntity.time?.toString().split(' ').last??'',
            style: Theme.of(context).textTheme.labelSmall,
          ),
          Image.network(
              widget.hourEntity.condition?.icon?.replaceFirst('//', 'https://')??'',
            height: 50,
          ),
          Text(
            '${widget.hourEntity.tempC.toString()} *C'??'',
            style: Theme.of(context).textTheme.labelSmall,
          ),
        ],
      ),
    );
  }
}
