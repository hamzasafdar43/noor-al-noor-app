import 'package:app/app/module/view_home_screen/Cart_items.dart';
import 'package:app/app/module/view_home_screen/navbar.dart';
import 'package:app/utils/app_colors.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Bottom Navbar (Fixed at Bottom)
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(vertical: 28),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          boxShadow: AppShadows.bottomNavShadow,
        ),
        child: Navbar(),
      ),

      body: SingleChildScrollView(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 20),
          alignment: Alignment.center,
          // color: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Logo
              const Image(image: AssetImage("assets/images/carrat.png")),

              const SizedBox(height: 12),

              // Location Row
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 18.17,
                    width: 15.13,
                    child: Icon(
                      Icons.location_on,
                      color: AppColors.locationIconColor,
                      size: 17,
                    ),
                  ),
                  SizedBox(width: 8),
                  Text(
                    "Dhaka, Banassre",
                    style: TextStyle(
                      color: AppColors.primaryTextColor,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // 🔍 Search Bar
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                height: 51.57,
                width: 364,
                decoration: BoxDecoration(
                  color: AppColors.secondaryColor,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  children: [
                    Image.asset(
                      "assets/images/search.png",
                      height: 18,
                      width: 18,
                    ),

                    const SizedBox(width: 10),
                    const Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "Search Store",
                          hintStyle: TextStyle(
                            color: AppColors.secondaryTextColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // Banner Image
              Container(
                width: double.infinity,
                height: 115,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  image: const DecorationImage(
                    image: AssetImage("assets/images/banner.png"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              const SizedBox(height: 28),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Exclusive Offer",
                    style: TextStyle(
                      color: AppColors.secondaryTextColor2,
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    "See all",
                    style: TextStyle(
                      color: AppColors.secondaryTextColor3,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Container(child: CartItems()),
            ],
          ),
        ),
      ),
    );
  }
}
