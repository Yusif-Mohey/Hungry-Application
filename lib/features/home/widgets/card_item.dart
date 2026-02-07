import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/shared/custom_text.dart';

class CardItem extends StatelessWidget {
  const CardItem({
    super.key,
    required this.image,
    required this.title,
    required this.description,
    required this.rate,
  });
  final String image, title, description, rate;
  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(image, width: 400, height: 130),
            // Image.network(
            //   image,
            //   width: 400,
            //   height: 130,
            //   fit: BoxFit.cover,
            //   loadingBuilder: (context, child, progress) {
            //     if (progress == null) return child;
            //     return Container(
            //       width: 400,
            //       height: 130,
            //       alignment: Alignment.center,
            //       child: CircularProgressIndicator(
            //         value: progress.expectedTotalBytes != null
            //             ? progress.cumulativeBytesLoaded /
            //                   (progress.expectedTotalBytes!)
            //             : null,
            //       ),
            //     );
            //   },
            //   errorBuilder: (context, error, stackTrace) {
            //     return Container(
            //       width: 400,
            //       height: 130,
            //       color: Colors.grey[200],
            //       child: Icon(Icons.broken_image, size: 48, color: Colors.grey),
            //     );
            //   },
            // ),
            Gap(20),

            CustomText(
              text: title,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),

            CustomText(text: description, color: Colors.black),

            Row(
              children: [
                CustomText(
                  text: "⭐ $rate",
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
                Spacer(),
                Icon(Icons.favorite, size: 16, color: AppColors.primary),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
