import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weatherapp/presentation/provider/search/search_provider.dart';
import 'package:weatherapp/presentation/screens/weather/weather_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  TextEditingController search=TextEditingController();
  @override
  void initState() {
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    final provider=context.watch<SearchProvider>();
    return ListView(
      padding: EdgeInsets.all(15),
      children: [
        Row(
          spacing: 1,
          children: [
            Expanded(
              child: TextField(
                controller: search,
                decoration: InputDecoration(
                  hintText: 'Search',
                  prefixIcon: Icon(Icons.search_rounded),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.only(bottomLeft: Radius.circular(10),topLeft: Radius.circular(10))
                  ),
                ),
              ),
            ),
            GestureDetector(
              onTap: (){
                if(search.text.isNotEmpty){
                  provider.searchRegion(search.text);
                }
              },
              child: Container(
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(bottomRight: Radius.circular(10),topRight: Radius.circular(10)),
                  color: Colors.blue,
                ),
                child: Icon(
                  Icons.search_rounded,
                  color: Colors.white,
                  size: 26,
                )
              ),
            ),
          ],
        ),
        SizedBox(height: 15),
        provider.loading
            ? Center(child: CircularProgressIndicator())
            : SizedBox(),
        for(var item in provider.searchValues)
          ListTile(
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (_)=>WeatherScreen(item: item)));
            },
            tileColor: Colors.white,
            title: Text(item.name??''),
            subtitle: Text(
                'Country : ${item.country?.isNotEmpty==true? item.country:'N/A'}\n'
                'Region : ${item.region?.isNotEmpty==true? item.region:'N/A'}'
            ),
          )
      ],
    );
  }
}
