import 'package:app/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CartItemDetail extends StatefulWidget {
  final Map<String, dynamic> data;

  const CartItemDetail({super.key, required this.data});

  @override
  State<CartItemDetail> createState() => _CartItemDetailState();
}

class _CartItemDetailState extends State<CartItemDetail> {
  bool isActiveProductDetail = false;
  bool isActiveNutrition = false;
  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildTopImageSection(),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTitleSection(),
                  const SizedBox(height: 20),
                  _buildQuantityPriceRow(),
                  const SizedBox(height: 20),
                  _buildProductDetailSection(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopImageSection() {
    return Container(
      height: 371,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.secondaryColor,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(25),
          bottomRight: Radius.circular(25),
        ),
      ),
      child: Stack(
        children: [
          /// Product Image Center
          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(25),
              child: Image.asset(
                widget.data["image"],
                width: 300,
                height: 200,
                fit: BoxFit.contain,
              ),
            ),
          ),

          /// Top Buttons
          Positioned(
            top: 30,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _iconBtn(Icons.arrow_back_ios, () => Navigator.pop(context)),
                _iconBtn(Icons.upload_outlined, () {}),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _iconBtn(IconData icon, VoidCallback onTap) {
    return IconButton(
      onPressed: onTap,
      icon: Icon(icon, color: Colors.black),
    );
  }

  Widget _buildTitleSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// TITLE & HEART
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              widget.data["title"],
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w400),
            ),
            Image.asset(
              "assets/icons/heart.png",
              color: AppColors.secondaryTextColor,
              height: 26,
            ),
          ],
        ),

        const SizedBox(height: 5),
        Text(
          widget.data["subtitle"],
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.secondaryTextColor,
          ),
        ),
      ],
    );
  }

  Widget _buildQuantityPriceRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildQuantityButtons(),

        Text(
          "${widget.data["price"]}",
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }

  Widget _buildQuantityButtons() {
    return Row(
      children: [
        _qtyBtn(Icons.remove, () {
          if (quantity > 1) setState(() => quantity--);
        }),

        const SizedBox(width: 10),

        _quantityBox(),

        const SizedBox(width: 10),

        _qtyBtn(Icons.add, () => setState(() => quantity++)),
      ],
    );
  }

  Widget _qtyBtn(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: SizedBox(
        width: 32,
        height: 32,
        child: Icon(icon, size: 30, color: AppColors.primaryTextColor),
      ),
    );
  }

  Widget _quantityBox() {
    return Container(
      height: 45,
      width: 45,
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.primaryTextColor),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Center(
        child: Text(
          quantity.toString(),
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  Widget _buildProductDetailSection() {
    return Column(
      children: [
        _divider(),

        _expandableHeader(
          title: "Product Detail",
          isActive: isActiveProductDetail,
          onTap: () =>
              setState(() => isActiveProductDetail = !isActiveProductDetail),
        ),

        if (isActiveProductDetail) ...[
          _detailsText(widget.data["details"]),
          _divider(),
        ] else ...[
          _divider(),
        ],

        const SizedBox(height: 10),

        _buildNutritionSection(),

        const SizedBox(height: 20),

        _addToCartButton(),
      ],
    );
  }

  Widget _expandableHeader({
    required String title,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          ),
          InkWell(
            onTap: onTap,
            child: SizedBox(
              width: 18,
              height: 18,
              child: SvgPicture.asset(
                isActive
                    ? 'assets/icons/down_arrow.svg'
                    : 'assets/icons/forward_arrow.svg',
                color: AppColors.secondaryTextColor2,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _detailsText(String? details) {
    return Padding(
      padding: const EdgeInsets.only(top: 8.0, bottom: 12),
      child: Text(
        details ?? "",
        style: TextStyle(fontSize: 16, color: Colors.grey[700]),
      ),
    );
  }

  Widget _buildNutritionSection() {
    final nutrition = widget.data["nutrition"] ?? {};

    return Column(
      children: [
        _expandableHeader(
          title: "Nutritions",
          isActive: isActiveNutrition,
          onTap: () => setState(() => isActiveNutrition = !isActiveNutrition),
        ),

        if (isActiveNutrition) ...[
          const SizedBox(height: 10),
          if (nutrition.isNotEmpty)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _nutritionRow("Calories", nutrition["calories"]),
                _nutritionRow("Carbs", nutrition["carbs"]),
                _nutritionRow("Protein", nutrition["protein"]),
                _nutritionRow("Fat", nutrition["fat"]),
              ],
            )
          else
            Text(
              "No nutrition data available.",
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
        ],
      ],
    );
  }

  Widget _nutritionRow(String label, String? value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 16)),
          Text(
            value ?? "-",
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  Widget _addToCartButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.secondaryTextColor3,
          padding: const EdgeInsets.all(16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(19),
          ),
        ),
        onPressed: () {},
        child: const Text(
          "Add to Cart",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _divider() {
    return Divider(
      color: AppColors.secondaryTextColor,
      thickness: 0.5,
      indent: 5,
      endIndent: 5,
    );
  }
}
