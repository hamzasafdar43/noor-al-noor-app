import 'package:app/app/module/navbar_pages/Explore_screen.dart';
import 'package:app/app/module/navbar_pages/cart_screen.dart';
import 'package:app/app/module/navbar_pages/favourite_screen.dart';
import 'package:app/app/module/navbar_pages/profile_screen.dart';
import 'package:app/app/module/navbar_pages/shop_screen.dart';
import 'package:app/utils/string_data.dart';
import 'package:flutter/material.dart';
import 'package:app/utils/app_colors.dart';

class Navbar extends StatefulWidget {
  const Navbar({Key? key}) : super(key: key);

  @override
  State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> {
  int currentIndex = 0;
  final Map<String, Widget> navigationRoutes = {
    "Shop": const ShopScreen(),
    "Explore": const ExploreScreen(),
    "Cart": const CartScreen(),
    "Favourite": const FavouriteScreen(),
    "Account": const ProfileScreen(),
  };

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: navbarData.asMap().entries.map((entry) {
        int index = entry.key;
        var item = entry.value;

        bool isActive = currentIndex == index;

        return InkWell(
          onTap: () {
            setState(() {
              currentIndex = index;
            });

            Navigator.pushNamed(
              context,
              navigationRoutes.keys.elementAt(index) == "Shop"
                  ? 'shop_screen'
                  : navigationRoutes.keys.elementAt(index) == "Explore"
                  ? 'explore_screen'
                  : navigationRoutes.keys.elementAt(index) == "Cart"
                  ? 'cart_screen'
                  : navigationRoutes.keys.elementAt(index) == "Favourite"
                  ? 'favourite_screen'
                  : 'profile_screen',
            );

            // Navigator.push(
            //   context,
            //   MaterialPageRoute(
            //     builder: (context) => navigationRoutes[item["title"]!]!,
            //   ),
            // );
          },

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                item["icon"]!,
                width: 24,
                height: 24,
                color: isActive ? AppColors.secondaryTextColor3 : Colors.black,
              ),
              const SizedBox(height: 4),
              Text(
                item["title"]!,
                style: TextStyle(
                  color: isActive
                      ? AppColors.secondaryTextColor3
                      : AppColors.blackColor,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
