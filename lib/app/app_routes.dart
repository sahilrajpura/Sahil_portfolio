import 'package:get/route_manager.dart';
import 'package:portfolio_app/features/home/home_screen.dart';

class Approuter {
  static const String home = '/home';

  static List<GetPage> routes = [
    GetPage(
      name: home,
      page: () => HomeScreen(),
      transition: Transition.rightToLeftWithFade,
      transitionDuration: const Duration(milliseconds: 600),
    ),
  ];
}
