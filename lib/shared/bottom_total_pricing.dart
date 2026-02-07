import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/shared/custom_app_button.dart';
import 'package:hungry/shared/custom_text.dart';

class BottomTotalPricing extends StatefulWidget {
  const BottomTotalPricing({
    super.key,
    required this.totalPrice,
    required this.btnText,
    this.onTap,
    this.widget,
  });
  final String totalPrice;
  final String btnText;
  final void Function()? onTap;
  final Widget? widget;

  @override
  State<BottomTotalPricing> createState() => _BottomTotalPricingState();
}

class _BottomTotalPricingState extends State<BottomTotalPricing> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade400,
            spreadRadius: 5,
            blurRadius: 7,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: 'Total',
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey.shade600,
                ),

                Gap(5),

                Row(
                  children: [
                    CustomText(
                      text: "\$",
                      color: AppColors.primary,
                      fontSize: 32,
                    ),
                    CustomText(
                      text: widget.totalPrice,
                      fontSize: 32,
                      fontWeight: FontWeight.w500,
                    ),
                  ],
                ),
              ],
            ),
            Row(
              children: [
                CustomAppButton(
                  text: widget.btnText,
                  onTap: widget.onTap ?? () {},
                  widget: widget.widget ?? SizedBox.shrink(),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
