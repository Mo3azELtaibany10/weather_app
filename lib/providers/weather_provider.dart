// import 'package:flutter/cupertino.dart';
// import 'package:untitled88/model/weather_model.dart';
//
// class weatherProvider extends ChangeNotifier
// {
//   weatherModel? _weatherData;
//
//   String? cityName;
//
//
//
//   set weatherData(weatherModel? weather)
//   {
//     _weatherData = weather;
//     notifyListeners();
//   }
//
//   weatherModel? get weatherData => _weatherData;
// }


import 'package:flutter/cupertino.dart';
import 'package:untitled88/model/weather_model.dart';

class weatherProvider extends ChangeNotifier {
  weatherModel? _weatherData;
  String? _cityName;

  // // Getter

  //
  // Setter
  set cityName(String? name) {
    _cityName = name;
    notifyListeners();
  }
  String? get cityName => _cityName;

  set weatherData(weatherModel? weather) {
    _weatherData = weather;
    notifyListeners();
  }

  weatherModel? get weatherData => _weatherData;
}
