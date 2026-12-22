// ignore_for_file: non_constant_identifier_names

class Date {
  final DateTime now = DateTime.now();

  

  // ----------------------------------
  String get_month(int month){
    switch (month)
    {
      case (1): 
        return "January";
      case (2): 
        return "February";
      case (3): 
        return "March";
      case (4): 
        return "April";
      case (5): 
        return "May";
      case (6): 
        return "June";
      case (7): 
        return "July";
      case (8): 
        return "August";
      case (9): 
        return "September";
      case (10): 
        return "October";
      case (11): 
        return "November";
      default:
        return "December";
      }
    }
  
  // -----------------------------------------
  String get_month2 (int month_num){
    print(month_num);

    var months = [];
    months.add("none");
    months.add("January");
    months.add("February");
    months.add("March");
    months.add("April");
    months.add("May");
    months.add("June");
    months.add("July");
    months.add("August");
    months.add("September");
    months.add("October");
    months.add("November");
    months.add("December");
    String month = months[month_num];
    // print("Month is $month");
    return month;
  }

  int get_month_num() {
    return now.month;
  }
}
