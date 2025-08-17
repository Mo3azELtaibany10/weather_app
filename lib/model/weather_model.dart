// class weatherModel
// {
//    final String timeNow;
//    final String date;
//    final double temp;
//    final double maxTemp;
//    final double minTemp;
//    final String weatherStateName;
//
//   weatherModel({
//     required this.timeNow,
//     required this.date,
//     required this.temp,
//     required this.maxTemp,
//     required this.minTemp,
//     required this.weatherStateName
//   });
//
//   factory weatherModel.fromJson(dynamic data)
//   {
//     var jsonData = data['forecast']['forecastday'][0]['day'] ;
//     return weatherModel(
//         timeNow: data ['location']['localtime'],
//         date: data ['current']['localtime'],
//         temp: data ['current']['temp_c'],
//         maxTemp: jsonData ['maxtemp_c'],
//         minTemp: jsonData ['mintemp_c'],
//         weatherStateName: jsonData ['condition']['text'],
//     );
//   }
//   @override
//   String toString() {
//     // TODO: implement toString
//     return super.toString();
//   }
// }

import 'dart:ui';

import 'package:flutter/material.dart';

class weatherModel
{

   String timeNow;
   String date;
   double temp;
   double maxTemp;
   double minTemp;
   String weatherStateName;

  weatherModel({
    required this.timeNow,
    required this.date,
    required this.temp,
    required this.maxTemp,
    required this.minTemp,
    required this.weatherStateName
  });

  factory weatherModel.fromJson(dynamic data)
  {
    var jsonData = data ['forecast']['forecastday'][0]['day'] ;
    return weatherModel(
        timeNow: data ['location']['localtime'],
        date: data ['current']['last_updated'],
        temp: data ['current']['temp_c'],
        maxTemp: jsonData ['maxtemp_c'],
        minTemp: jsonData ['mintemp_c'],
        weatherStateName: jsonData ['condition']['text'],
    );
  }
  @override
  String toString() {
    // TODO: implement toString
    return 'The temp is $temp , the max temp is $maxTemp , tne min temp is $minTemp';
  }

  String getImage()
  {
    if(weatherStateName == 'Sunny' || weatherStateName=='Light Cloud'||
    weatherStateName == 'Clear'){
      return 'assets/images/sunny.png';
    }else if(weatherStateName == 'Sleet' ||
    weatherStateName == 'Snow' ||
    weatherStateName =='Hail'){
      return 'assets/images/snow.png';
    }else if (weatherStateName == 'Heavy Cloud'){
      return 'assets/images/cloudy.png';
    }else if(weatherStateName == 'Light Rain' ||
    weatherStateName == 'Heavy Rain' ||
    weatherStateName == 'Showers'){
      return 'assets/images/rainy.png';
    }else if (weatherStateName == 'Thunderstorm'||
    weatherStateName == 'Thunder'){
      return 'assets/images/thunderstorm.png';
    }else {
      return 'assets/images/snow.png';
    }
  }

   MaterialColor getcolor()
   {
     if(weatherStateName == 'Sunny' || weatherStateName=='Light Cloud'||
         weatherStateName == 'Clear'){
       return Colors.orange;
     }else if(weatherStateName == 'Sleet' ||
         weatherStateName == 'Snow' ||
         weatherStateName =='Hail'){
       return Colors.blue;
     }else if (weatherStateName == 'Heavy Cloud'){
       return Colors.blueGrey;
     }else if(weatherStateName == 'Light Rain' ||
         weatherStateName == 'Heavy Rain' ||
         weatherStateName == 'Showers' || weatherStateName == 'Partly Cloudy'){
       return Colors.blue;
     }else if (weatherStateName == 'Thunderstorm'||
         weatherStateName == 'Thunder'){
       return Colors.grey;
     }else {
       return Colors.blue;
     }
   }
}