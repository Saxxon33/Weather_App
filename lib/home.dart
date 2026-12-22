import 'package:flutter/material.dart';
import 'package:weather/forecast.dart';
import 'package:weather/weather.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  
  

  @override
  Widget build(BuildContext context) {

    final today = DateTime.now();
    var weather1 = Weather(date: today);
    List<Weather> forecast = get_forecast(weather1);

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
          SizedBox(height: 20),
          Text(weather1.time1.get_date(),
          style: TextStyle(
            fontSize: 30,
          )),
          
          Text(weather1.time1.get_weekday(), 
            style: TextStyle(
              fontSize: 20,
            )
          ),
                
          
          SizedBox(height: 50),
          Text(weather1.get_weather(),
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
            )
            ),

          Image.asset(
            weather1.get_image(),
            width: 300,

          ),

          SizedBox(height: 50),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("High", 
                style: TextStyle(
                  fontSize: 25,
                )
              ),
              SizedBox(width: 30,),
              Text(weather1.get_high_temp(),
              style: TextStyle(
                  fontSize: 25,
                )),
            ]
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Low", 
              style: TextStyle(
                  fontSize: 25,
                )),
              SizedBox(width: 30,),
              Text(weather1.get_low_temp(),
              style: TextStyle(
                  fontSize: 25,
                )),
            ]
          ),
          

          Expanded(child: SizedBox()),
          TextButton(
            onPressed: (){
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => Forecast(forecast: forecast)
                ),
              );
            }, 
            child: Text(
              "5 Day Forcast",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              )
            ))
          /*
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Expanded(
                child: TextButton(
                  onPressed: (){}, 
                  child: Text("Today"))
              ),

              Expanded(
                child: TextButton(
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.blue[900],
                    foregroundColor: Colors.white,      
                  ),
                  onPressed: (){}, 
                  child: Text("5 Day"))
              ), 
            ]
          ),
        */

        ],
      )
    );
  }
}