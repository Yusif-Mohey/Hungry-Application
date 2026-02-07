import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/shared/custom_app_button.dart';
import 'package:hungry/shared/custom_text.dart';

class CartItem extends StatefulWidget {
  const CartItem({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.description,
    required this.quantity,
    this.onIncrement,
    this.onRemove,
    this.onDecrement,
    this.isLoading,
  });
  final String imageUrl;
  final String title;
  final String description;
  final int quantity;
  final VoidCallback? onIncrement;
  final VoidCallback? onDecrement;
  final VoidCallback? onRemove;
  final bool? isLoading;
  @override
  State<CartItem> createState() => _CartItemState();
}

class _CartItemState extends State<CartItem> {
  @override
  Widget build(BuildContext context) {
    return Container(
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
      height: 185,

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Column(
            children: [
              Image.network(widget.imageUrl, width: 100),
              CustomText(text: widget.title, fontWeight: FontWeight.bold),
              CustomText(text: widget.description),
            ],
          ),

          Spacer(),

          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomAppButton(
                    onTap: widget.onDecrement,
                    height: 43,
                    width: 39,
                    child: Icon(
                      CupertinoIcons.minus,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  Gap(30),

                  CustomText(
                    text: '${widget.quantity}',
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),

                  Gap(30),

                  CustomAppButton(
                    onTap: widget.onIncrement,
                    height: 43,
                    width: 39,
                    child: Icon(
                      CupertinoIcons.add,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),

              Gap(40),

              widget.isLoading == true
                  ? const CircularProgressIndicator()
                  : CustomAppButton(
                      text: 'Remove',
                      borderRadius: 30,
                      height: 50,
                      width: 154,
                      onTap: widget.onRemove,
                    ),
            ],
          ),
        ],
      ),
    );
  }
}
