import 'package:app/utils/string_data.dart';
import 'package:flutter/material.dart';
import 'package:app/utils/app_colors.dart'; // optional for text color

class Navbar extends StatelessWidget {
  const Navbar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: navbarData.map((item) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(item["icon"]!, width: 24, height: 24),
            const SizedBox(height: 4),
            Text(
              item["title"]!,
              style: const TextStyle(
                color: AppColors.blackColor,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        );
      }).toList(),
    );
  }
}
