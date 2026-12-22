// ignore_for_file: camel_case_types, non_constant_identifier_names

class Weather_Time {
  final DateTime date;
  int month_num = 1;
  String name = "";
  int low_temp = 50;
  int high_temp = 80;
  String season = "";

  Weather_Time ({required this.date,}){ 
    set_month();
  }

  // -----------------------------------------------
  String get_momth_name () {
    return name;
  }

  // --------------------------------
  void set_month() {
    month_num = date.month;
    switch (month_num)
    {
      case (1): 
        name = "January";
        low_temp = 25;
        high_temp = 60;
        season = "Winter";
      case (2): 
        name = "February";
        low_temp = 20;
        high_temp = 60;
        season = "Winter";
      case (3): 
        name = "March";
        low_temp = 50;
        high_temp = 70;
        season = "Spring";
      case (4): 
        name = "April";
        low_temp = 60;
        high_temp = 75;
        season = "Spring";
      case (5): 
        name = "May";
        low_temp = 65;
        high_temp = 80;
        season = "Spring";
      case (6): 
        name = "June";
        low_temp = 70;
        high_temp = 85;
        season = "Summer";
      case (7): 
        name = "July";
        low_temp = 75;
        high_temp = 90;
        season = "Summer";
      case (8): 
        name = "August";
        low_temp = 75;
        high_temp = 95;
        season = "Summer";
      case (9): 
        name = "September";
        low_temp = 70;
        high_temp = 100;
        season = "Fall";
      case (10): 
        name = "October";
        low_temp = 60;
        high_temp = 75;
        season = "Fall";
      case (11): 
        name = "November";
        low_temp = 50;
        high_temp = 75;
        season = "Fall";
      default:
        name = "December";
        low_temp = 45;
        high_temp = 70;
        season = "Winter";
      }
  }


  // ----------------------------------------------
  String get_date (){
    String month = name;
    String day = this.date.day.toString();
    String year = this.date.year.toString();
    String date = "$month $day, $year";
    return date;
  }
  
  // ------------------------------------------
  String get_weekday (){
    int weekday = date.weekday;
    var days = ['None', 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
    String the_day = days[weekday];
    return the_day;
  } 
}

  
