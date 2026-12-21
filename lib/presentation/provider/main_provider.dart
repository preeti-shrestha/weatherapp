import 'package:flutter/widgets.dart';

class MainProvider with ChangeNotifier{
  int currentIndex=0;
  changeIndex(int index){
    currentIndex=index;
    notifyListeners();
  }
}