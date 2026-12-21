import 'package:weatherapp/domain/entity/condition_entity.dart';

class ConditionModel extends ConditionEntity{
  ConditionModel({
    required super.text,
    required super.icon,
    required super.code
  });

  factory ConditionModel.fromJson(Map<String,dynamic> json)=>ConditionModel(
      text: json['text'],
      icon: json['icon'],
      code: json['code']
  );
}
