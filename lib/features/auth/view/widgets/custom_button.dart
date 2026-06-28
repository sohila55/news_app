import 'package:flutter/material.dart';
import 'package:news_app/core/utils/themes/dark_theme.dart';

class CustomButton extends StatelessWidget {
  CustomButton({super.key, this.ontap, this.title, this.isLoading = false}) {
    assert(title != null || isLoading == true);
  }
  final VoidCallback? ontap;
  final String? title;
  final bool isLoading;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppDarkColors.orangeColor,
        foregroundColor: const Color.fromRGBO(11, 13, 20, 1),
        fixedSize: Size(double.maxFinite, 50.0),
      ),

      onPressed: ontap,
      child: isLoading
          ? Center(child: CircularProgressIndicator.adaptive())
          : Text(
              title!,
              style: TextTheme.of(context).bodyMedium!.copyWith(
                color: AppDarkColors.greyColor,
                fontSize: 18.0,
              ),
            ),
    );
  }
}
