import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:untitled88/model/weather_model.dart';
import 'package:untitled88/providers/weather_provider.dart';
import 'package:untitled88/search_page.dart';

class HomePage extends StatelessWidget {

  weatherModel? weatherData;

  @override
  Widget build(BuildContext context) {

    weatherData = Provider.of<weatherProvider>(context).weatherData;


    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) {
                  return SearchPage();
                }),
              );
            },
            icon: Icon(CupertinoIcons.search),
            color: Colors.white,
          ),
        ],
        title: Text(
          'Weather App',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 30.0,
            color: Colors.white,
          ),
        ),
      ),
      body: weatherData == null
          ? Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'There is no weather 😔',
              style: TextStyle(color: Colors.grey, fontSize: 30.0),
            ),
            Text(
              'Start searching now 🔍',
              style: TextStyle(fontSize: 25.0, color: Colors.grey),
            )
          ],
        ),
      )
          : Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(colors:
          [
            // weatherData!.getcolor(),
            weatherData!.getcolor()[500]!,
            weatherData!.getcolor()[400]!,
            weatherData!.getcolor()[300]!,
            weatherData!.getcolor()[200]!,
          ],
            begin:Alignment.topCenter ,
            end:Alignment.bottomCenter ,
          )
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Spacer(
              flex: 1,
            ),
            Text(
              Provider.of<weatherProvider>(context).cityName??'',
              style: TextStyle(
                fontSize: 30.0,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Updated at'),
                SizedBox(
                  width: 10,
                ),
                Text(weatherData!.date,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15.0
                ),),
              ],
            ),
            SizedBox(
              height: 80.0,
            ),
            Padding(
              padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: 20.0),
              child: Row(
                children: [
                  Image.asset(weatherData!.getImage(),
                    height: 100.0,
                    width: 100.0,
                  ),
                  Spacer(
                    flex: 1,
                  ),
                  Text(
                    weatherData!.temp.toInt().toString(),
                    style: TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 40.0),
                  ),
                  Spacer(
                    flex: 1,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text('Max Temp : ${weatherData!.maxTemp.toInt()}'),
                        ],
                      ),
                      Text('Min Temp : ${weatherData!.minTemp.toInt()}'),
                    ],
                  )
                ],
              ),
            ),
            SizedBox(
              height: 30.0,
            ),
            Text(
              weatherData?.weatherStateName?? '',
              style: TextStyle(
                  fontSize: 35, fontWeight: FontWeight.bold),
            ),
            Spacer(
              flex: 2,
            ),
            Text(
                'The Time Now is   ${weatherData!.timeNow}',
              style: TextStyle(
                fontSize: 20.0,
                fontWeight: FontWeight.bold
              ),
            ),
            SizedBox(
              height: 30,
            )
          ],
        ),
      ),
    );
  }
}
