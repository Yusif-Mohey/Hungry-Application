import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/shared/custom_text.dart';

class OrederDetailsWidget extends StatelessWidget {
  const OrederDetailsWidget({
    super.key,
    required this.orderPrice,
    required this.taxesPrice,
    required this.delivaryFess,
    required this.delivaryTime,
  });
  final String orderPrice, taxesPrice, delivaryFess, delivaryTime;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        CustomText(
          text: 'Order Summary',
          fontSize: 25,
          fontWeight: FontWeight.bold,
        ),

        Gap(20),

        orderDetails('Order', orderPrice),

        Gap(10),

        orderDetails('Taxes', taxesPrice),
        Gap(10),
        orderDetails('Delivary fees', delivaryFess),
        Gap(8),
        Divider(),
        Gap(25),
        orderDetails(
          'Total:',
          '${double.parse(orderPrice) + double.parse(taxesPrice) + double.parse(delivaryFess)}',
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
        Gap(20),

        orderDetails(
          ' Estimated delivery time:',
          '$delivaryTime mins',
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ],
    );
  }

  Padding orderDetails(
    String name,
    String price, {
    Color? color,
    FontWeight? fontWeight,
    double? fontSize,
  }) {
    final textColor = color ?? Colors.grey.shade600;
    final textFontWeight = fontWeight;
    final textFontSize = fontSize ?? 18;
    return Padding(
      padding: const EdgeInsets.only(left: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CustomText(
            text: name,
            fontSize: textFontSize,
            color: textColor,
            fontWeight: textFontWeight,
          ),
          CustomText(
            text: '\$$price',
            fontSize: textFontSize,
            color: textColor,
            fontWeight: textFontWeight,
          ),
        ],
      ),
    );
  }
}
