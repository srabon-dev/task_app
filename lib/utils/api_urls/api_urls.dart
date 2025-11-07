class ApiUrls {
  static const base = "https://ezyappteam.ezycourse.com/api/app";

  static String login() => '$base/student/auth/login';
  static String logOut() => '$base/student/auth/logout';
  static String eventList({required int days}) => '$base/student/order/getMyEventList-calender?month_diff=$days';
  static String appointmentList({required int days}) => '$base/student/appointment-events/calender?month_diff=$days';
  static String eventDetails({required String slug}) => '$base/public/events/getSingleEvent/$slug';
}
