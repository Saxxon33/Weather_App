import 'package:flutter/material.dart';
import 'package:weather/weather.dart';

class Forecast extends StatelessWidget {
  const Forecast( {required this.forecast, super.key});

  final List<Weather> forecast;

  @override
  Widget build(BuildContext context) {
    var for_len = forecast.length;
    return Scaffold(
      backgroundColor: Colors.blue[300],
      appBar: AppBar(
        title: Text("Weather App"),
        centerTitle: true,
        backgroundColor: Colors.blue[500],
      ),
      body: 
        Column(
        
        children: [       
          Expanded(    
            child: ListView.builder(
                itemCount: forecast.length,
                itemBuilder: (_, index) {
                return Container(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical:15),
                    //color: Colors.blue[300],
                    decoration: BoxDecoration(
                      color: Colors.blue[300],
                      border: Border.all(
                        width: 1, 
                        color: Colors.black,
                      )
                    ),
                        child: Row(
                        children: [
                        Image.asset(
                          forecast[index].weather_image,
                          width: 75,
                        ),
                        SizedBox(width: 50),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(forecast[index].time1.get_weekday(),
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              )),
                              Text(forecast[index].time1.get_date()),
                              Text(forecast[index].get_weather()),
                            ],
                          )
                        ],
                      ),
                    );
                     
                  }                  
                ),
            ),
          TextButton(
            onPressed: (){
              Navigator.pop(context);
            }, 
            child: Text("Today's Forecast",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              )
              ),
            )
          
        ],
      ),
    );
  }
}