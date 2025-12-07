import 'package:app/app/module/navbar_pages/Explore_screen.dart';
import 'package:app/app/module/navbar_pages/cart_screen.dart';
import 'package:app/app/module/navbar_pages/favourite_screen.dart';
import 'package:app/app/module/navbar_pages/profile_screen.dart';
import 'package:app/app/module/view_home_screen/cart_item_detail.dart';
import 'package:app/app/module/view_home_screen/home_page.dart';
import 'package:app/utils/route_name.dart' show RouteName;
import 'package:flutter/material.dart';

class Routes {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteName.HomeScreen:
        return MaterialPageRoute(builder: (_) => const HomePage());
      case RouteName.ExploreScreen:
        return MaterialPageRoute(builder: (_) => const ExploreScreen());
      case RouteName.CartScreen:
        return MaterialPageRoute(builder: (_) => const CartScreen());
      case RouteName.FavouriteScreen:
        return MaterialPageRoute(builder: (_) => const FavouriteScreen());
      case RouteName.ProfileScreen:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      case RouteName.CartItemDetail:
        final data = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(builder: (_) => CartItemDetail(data: data));

      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text("No route defined"))),
        );
    }
  }
}
