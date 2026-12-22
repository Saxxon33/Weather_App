import 'dart:math';
import 'package:weather/weather_time.dart';

class Weather {
    final DateTime date;
    Weather_Time time1 = Weather_Time(date: DateTime.now());
    int low_temp = 0;
    int high_temp = 80;
    String weather = "Sunny";

    // pictures
    String sunny = "public/images/sunny.png";
    String rainy = "public/images/rain.png";
    String cloudy = "public/images/partly_cloudy.png";
    String snow = "public/images/snow.png";
    String thunder = "public/images/thunder.png";
    String weather_image = "";

    Weather ({required this.date,})
    {
      time1 = Weather_Time(date: date);
      set_Weather();
    }

    // ------------------------------------------------
    void set_Weather(){
        String season = time1.season;
        
        // calculate low temp
        Random random = Random();
        int low_temp_range = time1.high_temp - time1.low_temp - 10; 
        low_temp = time1.low_temp + random.nextInt(low_temp_range);
        
        // calculate hgih temp
        int high_temp_range = time1.high_temp - low_temp - 5;
        high_temp = low_temp + (random.nextInt(high_temp_range) + 5);
        
        // Determine weatehr
        int weather_num = random.nextInt(4) + 1;
        // int weather_num = 4;
        // time1.season = "winter";
        switch (weather_num) {
            case 2: 
              weather ="Partly Cloudy";
              weather_image = cloudy;
            case 3:
              weather = "Rainy";
              weather_image = rainy;
            case 4:
              if (time1.season == "Winter"){
                weather = "Snow Storm";
                weather_image = snow;
                low_temp = 20 + random.nextInt(12);
                high_temp = low_temp + random.nextInt(10);
              } else {
                weather = "Thunder Storms";
                weather_image = thunder;
              }
            /*
            case 5:
              if (season == "Winter"){
                weather = "Blizzard";
                low_temp = 20 + random.nextInt(10);
                high_temp = low_temp + random.nextInt(10);
              } else if (season == "Summer") {
                weather = "Extereme Heat";
                high_temp = 90 + random.nextInt(10);
                low_temp = high_temp - random.nextInt(10);      
              } else if (season == "Spring"){
                weather = "Tornado";
              } else if (season == "Fall") {
                weather = "Hurricane";
              }
            */
            default:
              weather = "Sunny";
              weather_image = sunny;
        }
    }

    // -------------------------------------------------
    String get_weather(){
      return weather;
    }

    // -------------------------------------------------
    String get_high_temp(){
      return high_temp.toString();
    }

    // ---------------------------------------------------------------
    String get_low_temp (){
      return low_temp.toString();
    }

    // ---------------------------------------------------
    String get_image(){
      return weather_image;
    }
}

List<Weather> get_forecast(Weather weather1){
  final today = DateTime.now();
  List<Weather> forecast = [weather1];
  for (int i=1; i<=5; i++)
  {
    var next_day = DateTime(today.year, today.month, today.day + i);
    var next_weather =  Weather(date: next_day);
    // print(next_weather.get_weather());
    forecast.add(next_weather);
  
  }
  return forecast;
}