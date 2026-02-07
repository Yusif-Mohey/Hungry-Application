import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/shared/custom_app_button.dart';
import 'package:hungry/shared/custom_text.dart';

class CustomProfileBottomBTN extends StatelessWidget {
  const CustomProfileBottomBTN({
    super.key,
    required this.btnText,
    required this.icon,
    required this.fillColor,
    required this.textColor,
    required this.width,
    this.onTap,
    required this.borderColor,
  });
  final String btnText;
  final IconData icon;
  final Color fillColor, textColor, borderColor;
  final double width;
  final void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          CustomAppButton(
            height: 70,
            width: width,
            btnColor: fillColor,
            borderColor: borderColor,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomText(
                  text: btnText,
                  color: textColor,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
                Gap(20),
                Icon(icon, color: textColor, size: 32),
              ],
            ),
          ),
        ],
      ),
    );
  }
}



// Handle the Text Over flow
// Handle the Spacing Over flow
// Complete profile View ✅
// Page Buliding Above the other 
// Application Routation 
// Remove the Bottom NavigatorBar from the Profile View
// Cilck Color Bottom Sheet 
// Smile Optinal 