part of 'route_imports.dart';

class AppRoutes {
  static String home = "/home";


  static List<GetPage<dynamic>> routes = [
   
    GetPage(
      name: '/home',
      page: () => HomeScreen(),
    ),
  ];
}
