import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/shared/custom_text.dart';

class CustomProfileTextField extends StatefulWidget {
  const CustomProfileTextField({
    super.key,
    required this.controller,
    required this.labelText,
    this.isPassword,
    this.isVisiable,
    this.keyboardType,
  });
  final TextEditingController controller;
  final String labelText;
  final TextInputType? keyboardType;
  final bool? isPassword, isVisiable;

  @override
  State<CustomProfileTextField> createState() => _CustomProfileTextFieldState();
}

class _CustomProfileTextFieldState extends State<CustomProfileTextField> {
  late bool isVisiable;
  @override
  void initState() {
    isVisiable = widget.isVisiable ?? false;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: widget.controller,
      cursorColor: Colors.white,
      obscureText: isVisiable,
      keyboardType: widget.keyboardType,
      style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600),
      decoration: InputDecoration(
        label: CustomText(
          text: widget.labelText,
          color: AppColors.primary,
          fontSize: 20,
        ),
        border: borderDecoration(),
        enabledBorder: borderDecoration(),
        disabledBorder: borderDecoration(),
        focusedBorder: borderDecoration(),
        suffixIcon: GestureDetector(
          onTap: () {
            setState(() {
              isVisiable = !isVisiable;
            });
          },
          child: isVisiable == true
              ? Icon(CupertinoIcons.eye_slash_fill)
              : Icon(CupertinoIcons.eye_solid),
        ),
        suffixIconColor: widget.isPassword == true
            ? Colors.white
            : Colors.transparent,
      ),
    );
  }

  OutlineInputBorder borderDecoration() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(16)),
      borderSide: BorderSide(color: AppColors.primary),
    );
  }
}
