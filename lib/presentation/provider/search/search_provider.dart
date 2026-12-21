import 'package:flutter/cupertino.dart';
import 'package:weatherapp/domain/entity/search_entity.dart';
import 'package:weatherapp/domain/usecase/search_region.dart';

class SearchProvider with ChangeNotifier{
  SearchRegion searchRegionUseCase;
  List<SearchEntity> searchValues=[];
  SearchProvider(this.searchRegionUseCase);
  bool loading=false;
  Future<void> searchRegion(String city) async{
    loading= true;
    notifyListeners();
    final res=await searchRegionUseCase(city);
    if(res!=null){
      searchValues=res;
    }
    loading =false;
    notifyListeners();
  }
}