import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/core/network/api_error.dart';
import 'package:hungry/features/auth/data/auth_repo.dart';
import 'package:hungry/features/auth/data/user_model.dart';
import 'package:hungry/features/checkout/widgets/oreder_details_widget.dart';
import 'package:hungry/features/checkout/widgets/payment_way.dart';
import 'package:hungry/shared/bottom_total_pricing.dart';
import 'package:hungry/shared/custom_snack_bar.dart';
import 'package:hungry/shared/custom_text.dart';

class CheckOutView extends StatefulWidget {
  const CheckOutView({super.key, required this.orderPrice});
  final String orderPrice;
  @override
  State<CheckOutView> createState() => _CheckOutViewState();
}

class _CheckOutViewState extends State<CheckOutView> {
  // GetCartResponse? cartResponse;
  UserModel? userModel;
  AuthRepo authRepo = AuthRepo();

  Future<void> getProfileData() async {
    try {
      final user = await authRepo.getProfileData();
      setState(() {
        userModel = user;
      });
    } catch (e) {
      String errorMsg = 'Error in Profile';
      if (e is ApiError) {
        errorMsg = e.message;
      }
      ScaffoldMessenger.of(context).showSnackBar(customSnack(errorMsg));
    }
  }

  String selectedMethod = 'Cash';
  bool isSelected = true;
  @override
  initState() {
    getProfileData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Icon(Icons.arrow_back),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                OrederDetailsWidget(
                  orderPrice: widget.orderPrice ?? '0',
                  taxesPrice: '0.3',
                  delivaryFess: '1.5',
                  delivaryTime: '15 - 30',
                ),

                Gap(80),

                CustomText(
                  text: 'Payment methods',
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),

                Gap(25),

                // ListTile(
                //   onTap: () {
                //     setState(() {
                //       selectedMethod = 'Cash';
                //     });
                //   },
                //   contentPadding: EdgeInsets.symmetric(
                //     vertical: 8,
                //     horizontal: 16,
                //   ),
                //   shape: RoundedRectangleBorder(
                //     borderRadius: BorderRadiusGeometry.circular(16),
                //   ),
                //   tileColor: Color(0xff3C2f2f),
                //   title: CustomText(
                //     text: 'Cash on Delivery',
                //     color: Colors.white,
                //   ),
                //   leading: Image.asset('assets/logo/cash.png'),
                //   trailing: Radio<String>(
                //     value: 'Cash',
                //     activeColor: Colors.white,
                //     groupValue: selectedMethod,
                //     onChanged: (v) {
                //       setState(() {
                //         selectedMethod = v!;
                //       });
                //     },
                //   ),
                // ),
                PaymentWay(
                  selectedMethod: selectedMethod,
                  value: 'Cash',
                  title: 'Cash on Delivery',
                  imgIcon: 'assets/logo/cash.png',
                  bcColor: Color(0xff3C2f2f),
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  onChanged: (value) {
                    setState(() {
                      selectedMethod = value;
                    });
                  },
                ),

                Gap(15),

                userModel!.visa == null
                    ? SizedBox.shrink()
                    : PaymentWay(
                        selectedMethod: selectedMethod,
                        value: 'Visa',
                        title: 'Debit Card',
                        imgIcon: 'assets/logo/visa.webp',
                        bcColor: Color(0xff0D3E97),
                        subtitle: userModel!.visa ?? '**** **** **** 2342',
                        imgWidth: 50,

                        height: 80,
                        onChanged: (value) {
                          setState(() {
                            selectedMethod = value;
                          });
                        },
                      ),

                Gap(5),

                Row(
                  children: [
                    Checkbox(
                      value: isSelected,
                      onChanged: (v) {
                        setState(() {
                          isSelected = !isSelected;
                        });
                      },
                      activeColor: Color(0xffEF2A39),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(4),
                      ),
                    ),

                    CustomText(
                      text: 'Save card details for future payments',
                      color: Colors.grey.shade500,
                    ),
                  ],
                ),

                Gap(200),
              ],
            ),
          ),
        ),
      ),

      bottomSheet: Container(
        height: 100,
        color: Colors.white,
        child: BottomTotalPricing(
          totalPrice: '${double.parse(widget.orderPrice) + 1.5 + 0.3}',
          btnText: 'Pay Now',
          onTap: () {
            paymentAction(context, true);
            // paymentAction(context, false);
          },
        ),
      ),
    );
  }

  Future<dynamic> paymentAction(BuildContext context, bool success) {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => Dialog(
        backgroundColor: Colors.transparent,
        child: Center(
          child: Container(
            width: double.infinity,
            margin: const EdgeInsets.symmetric(horizontal: 24),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Success Icon
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: success ? AppColors.primary : Color(0xFF6B131A),
                    shape: BoxShape.circle,
                  ),
                  child: success
                      ? Icon(Icons.check, color: Colors.white, size: 36)
                      : Icon(Icons.error, color: Colors.white, size: 36),
                ),

                Gap(16),
                // Title
                CustomText(
                  text: success ? "Success !" : "Failed",
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),

                Gap(8),

                // Subtitle
                CustomText(
                  text: success
                      ? "Your payment was successful.\n"
                            "A receipt for this purchase has\n"
                            "been sent to your email."
                      : "Your payment was Failed.\n"
                            "Please Try agin with another way.",
                  textAlign: TextAlign.center,
                  fontSize: 14,
                  color: Colors.grey,
                ),

                Gap(24),
                // Button
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: success
                          ? AppColors.primary
                          : Color(0xFF6B131A),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: const Text(
                      "Go Back",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}




// Profile View 

