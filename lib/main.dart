import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:untitled88/model/weather_model.dart';
import 'package:untitled88/providers/weather_provider.dart';

import 'home_page.dart';

void main() {
  runApp( MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (BuildContext context)
      {
        return weatherProvider();
      },
      child: MaterialApp(
        theme: ThemeData(
          appBarTheme: AppBarTheme(
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
          ),
        ),
        home:HomePage(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}

