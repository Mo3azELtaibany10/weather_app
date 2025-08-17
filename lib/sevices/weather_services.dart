// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:untitled88/model/weather_model.dart';
// class weatherServices
// {
//   Future<weatherModel> getWeather({required String cityName})
//   async {
//     String apiKey = '5d8757e971774a8294f83232250208';
//     String baseUrl = 'https://api.weatherapi.com/v1';
//     Uri url = Uri.parse('$baseUrl/forecast.json?key=$apiKey&q=$cityName&days=7&aqi=no&alerts=no');
//     http.Response response= await http.get(url);
//      Map<String , dynamic> data= jsonDecode(response.body);
//      weatherModel weather = weatherModel.fromJson(data);
//      return weather;
//   }
// }


import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:untitled88/model/weather_model.dart';
class weatherServices
{
  Future<weatherModel> getWeather({required String cityName})
  async {
    String baseUrl = 'https://api.weatherapi.com/v1';
    String apiKey = '5d8757e971774a8294f83232250208';
    Uri url = Uri.parse('$baseUrl/forecast.json?key=$apiKey&q=$cityName&days=7&aqi=no&alerts=no');
    http.Response response= await http.get(url);
    Map<String , dynamic>data= jsonDecode(response.body);

    weatherModel weather = weatherModel.fromJson(data);
    return weather;
  }
}
