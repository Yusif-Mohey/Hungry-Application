import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/shared/custom_text.dart';

class UserHeader extends StatelessWidget {
  const UserHeader({super.key, required this.name, required this.image});
  final String name;
  final String image;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SvgPicture.asset(
              'assets/logo/hungry.svg',
              color: AppColors.primary,
              height: 30,
            ),
            Gap(5),
            CustomText(
              text: 'Hello, ${name.isNotEmpty ? name : 'Guest'}',
              color: Colors.grey.shade600,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ],
        ),
        Spacer(),
        image.isEmpty
            ? CircleAvatar(
                radius: 30,
                backgroundColor: Colors.grey.shade300,
                child: Icon(Icons.person, color: Colors.white, size: 30),
              )
            : CircleAvatar(
                radius: 30,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: Image.network(
                    image,
                    fit: BoxFit.cover,
                    width: 60,
                    height: 60,
                  ),
                ),
              ),
      ],
    );
  }
}
