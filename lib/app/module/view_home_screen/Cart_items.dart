import 'package:app/utils/app_colors.dart';
import 'package:app/utils/route_name.dart';
import 'package:app/utils/string_data.dart';
import 'package:flutter/material.dart';

class CartItems extends StatelessWidget {
  const CartItems({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 280, // adjust as needed
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: cardData.length,
        itemBuilder: (context, index) {
          final item = cardData[index];

          return Container(
            margin: EdgeInsets.only(right: 12),
            height: 248.51,
            width: 173.32,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(width: 1, color: Color(0xFFE2E2E2)),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              children: [
                // -------- TOP SECTION (IMAGE) ---------
                Expanded(
                  flex: 1,
                  child: ClipRRect(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(18),
                      topRight: Radius.circular(18),
                    ),
                    child: Image.asset(
                      item["image"]!,

                      width: 103.43,
                      height: 62,
                    ),
                  ),
                ),

                // -------- BOTTOM SECTION (TEXT + BUTTON) ---------
                Expanded(
                  flex: 1,
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item["title"]!,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 4),

                        Text(
                          item["subtitle"]!,
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                        ),

                        SizedBox(height: 25),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              item["price"]!,
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(
                              height: 45.67,
                              width: 45.67,
                              child: ElevatedButton(
                                onPressed: () {
                                  Navigator.pushNamed(
                                    context,
                                    RouteName.CartItemDetail,
                                    arguments: item,
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                      AppColors.cardItemAddButtonColor,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(17),
                                  ),
                                  padding:
                                      EdgeInsets.zero, // remove default padding
                                ),
                                child: Center(
                                  child: Icon(
                                    Icons.add,
                                    size: 28,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
