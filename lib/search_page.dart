import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:untitled88/model/weather_model.dart';
import 'package:untitled88/providers/weather_provider.dart';

import 'package:untitled88/sevices/weather_services.dart';

class SearchPage extends StatelessWidget {
  String? cityName;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Search a city',
        style: TextStyle(
          fontSize: 25.0,
          fontWeight: FontWeight.bold,
          color: Colors.white
        ),),
        leading: IconButton(onPressed: ()
        {
          Navigator.pop(context);
        },
            icon: Icon(CupertinoIcons.back),color: Colors.white,),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: 20.0
          ),
          child: TextFormField(
            keyboardType: TextInputType.visiblePassword,
            onFieldSubmitted: (data)
            async {
              cityName=data;
              weatherServices services =weatherServices();
              weatherModel weather = await services.getWeather(cityName: cityName!);
              Provider.of<weatherProvider>(context , listen: false).weatherData = weather;
              Provider.of<weatherProvider>(context, listen: false).cityName = cityName;
              Navigator.pop(context);
            },
            decoration: InputDecoration(
              contentPadding: EdgeInsetsDirectional.symmetric(
                vertical: 20,
                horizontal: 10
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.blue),
                borderRadius: BorderRadius.circular(20)
              ),
              hintText: 'Enter the cuty name',
              labelText: 'Search',
              hintStyle: TextStyle(
                color: Colors.grey
              ),
              suffixIcon: Icon(CupertinoIcons.search,color: Colors.grey,),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),

              )
            ),
          ),
        ),
      ),
    );
  }
}

