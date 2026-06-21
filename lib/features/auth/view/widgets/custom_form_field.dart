import 'package:flutter/material.dart';
import 'package:news_app/core/utils/themes/dark_theme.dart';

class CustomFormField extends StatelessWidget {
  const CustomFormField({
    super.key,
    required this.controller,
    required this.hint,
    required this.suffixIcon,
    required this.validator,
    required this.max,
    required this.obsecure,
  });

  final TextEditingController controller;
  final String hint;
  final IconData suffixIcon;
  final VoidCallback validator;
  final int max;
  final bool obsecure;

  @override
  Widget build(BuildContext context) {
    bool isPressed = false;
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.0),
          borderSide: BorderSide(color: AppDarkColors.greyColor),
        ),
        // enabledBorder: OutlineInputBorder(
        //   borderSide: BorderSide(color: AppDarkColors.greyColor),
        //   borderRadius: BorderRadius.all(Radius.circular(20.0)),
        // ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppDarkColors.redColor),
          borderRadius: BorderRadius.all(Radius.circular(16.0)),
        ),
        fillColor: AppDarkColors.black2Color,
        filled: true,
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppDarkColors.orangeColor),
          borderRadius: BorderRadius.all(Radius.circular(20.0)),
        ),

        hint: Text(
          hint,
          style: TextTheme.of(context).bodyMedium!.copyWith(
            color: AppDarkColors.greyColor,
            fontSize: 14.0,
          ),
        ),

        suffixIcon: IconButton(
          onPressed: () {
            isPressed = !isPressed;
          },
          icon: Icon(suffixIcon, color: AppDarkColors.greyColor, size: 25),
        ),
      ),
      style: TextTheme.of(
        context,
      ).bodyMedium!.copyWith(color: AppDarkColors.orangeColor, fontSize: 16.0),
      maxLength: max,
      obscureText: obsecure,
      validator: (value) {},
    );
  }
}
