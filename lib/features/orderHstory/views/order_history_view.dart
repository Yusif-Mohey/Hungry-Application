import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/shared/custom_app_button.dart';
import 'package:hungry/shared/custom_text.dart';

class OrderHistoryView extends StatelessWidget {
  const OrderHistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 8.0,
              horizontal: 20.0,
            ),
            child: ListView.builder(
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12.5),
                  child: Container(
                    padding: EdgeInsets.all(16.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.shade300,
                          spreadRadius: 2,
                          blurRadius: 5,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    width: double.infinity,
                    child: Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Image.asset('assets/test/test.png', width: 120),

                            Spacer(),

                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomText(
                                  text: 'Hamburger',
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),

                                Gap(10),

                                CustomText(text: 'Qty: X3', fontSize: 20),

                                Gap(10),

                                Row(
                                  children: [
                                    CustomText(
                                      text: 'Price: 25.99',
                                      fontSize: 20,
                                    ),
                                    CustomText(
                                      text: '\$',
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),

                        Gap(10),

                        CustomAppButton(
                          text: 'Reorder',
                          borderRadius: 12,
                          btnColor: Colors.grey.shade400,
                          height: 50,
                          width: double.infinity,
                          // onTap: widget.onRemove,
                        ),
                      ],
                    ),
                  ),
                );
              },
              itemCount: 12,
              shrinkWrap: true,
            ),
          ),
        ),
      ),
    );
  }
}
