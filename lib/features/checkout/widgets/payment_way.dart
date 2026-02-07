// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:hungry/shared/custom_text.dart';

class PaymentWay extends StatelessWidget {
  const PaymentWay({
    super.key,
    required this.selectedMethod,
    required this.value,
    required this.title,
    required this.imgIcon,
    required this.onChanged,
    this.bcColor,
    this.subtitle,
    this.fontWeight,
    this.fontSize,
    this.imgWidth,
    this.borderColor,
    this.radioColor,
    this.trailing,
    this.textColor,
    this.height,
    this.verticalContentPadding,
  });
  final String selectedMethod, value, title, imgIcon;
  final String? subtitle;
  final Color? bcColor, borderColor, radioColor, textColor;
  final FontWeight? fontWeight;
  final double? fontSize, imgWidth, height, verticalContentPadding;
  final Function(String) onChanged;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(24)),
      child: Center(
        child: ListTile(
          onTap: () {
            onChanged(value);
          },
          contentPadding: EdgeInsets.symmetric(
            vertical: verticalContentPadding ?? 8,
            horizontal: 16,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(16),
          ),
          tileColor: bcColor,
          title: CustomText(
            text: title,
            color: textColor ?? Colors.white,
            fontWeight: fontWeight,
            fontSize: fontSize,
          ),
          subtitle: subtitle != null
              ? CustomText(text: subtitle!, color: textColor ?? Colors.white)
              : null,
          leading: Image.asset(imgIcon, width: imgWidth, color: textColor),
          trailing:
              trailing ??
              Radio<String>(
                value: value,
                activeColor: radioColor ?? Colors.white,
                groupValue: selectedMethod,
                onChanged: (v) {
                  onChanged(v!);
                },
              ),
        ),
      ),
    );
  }
}
