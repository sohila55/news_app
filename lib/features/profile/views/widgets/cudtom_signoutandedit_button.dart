import 'package:flutter/material.dart';
import 'package:news_app/core/utils/themes/dark_theme.dart';

class CudtomSignoutandeditButton extends StatelessWidget {
  CudtomSignoutandeditButton({
    super.key,
    this.onpressed,
    this.title,
    this.icon,
    this.isLoading = false,
  }) {
    assert(title != null || isLoading == true);
  }

  final VoidCallback? onpressed;
  final String? title;
  final IconData? icon;
  final bool isLoading;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppDarkColors.black2Color,
        foregroundColor: AppDarkColors.grey2Color,
        fixedSize: Size.fromHeight(60.0),
      ),
      onPressed: onpressed,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: AppDarkColors.grey2Color, size: 20.0),

          if (isLoading)
            CircularProgressIndicator.adaptive()
          else
            Text(
              title!,
              style: TextTheme.of(context).headlineMedium!.copyWith(
                color: AppDarkColors.whiteColor,
                fontSize: 12,
              ),
            ),
        ],
      ),
    );
  }
}
