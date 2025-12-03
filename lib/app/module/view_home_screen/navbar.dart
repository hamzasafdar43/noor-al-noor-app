import 'package:flutter/material.dart';

class Navbar extends StatelessWidget {
  const Navbar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.end,

      children: [
        Text("Home"),
        Text("Categories"),
        Text("Cart"),
        Text("Profile"),
      ],
    );
  }
}
