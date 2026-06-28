import 'package:flutter/material.dart';
import 'package:news_app/core/utils/themes/dark_theme.dart';

class ReadingStreakAndTimeSpent extends StatelessWidget {
  const ReadingStreakAndTimeSpent({
    super.key,
    required this.midTitle,
    required this.endTitle,
    required this.icon,
  });
  final String midTitle;
  final String endTitle;
  final IconData icon;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      width: 100,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppDarkColors.black2Color,
          borderRadius: BorderRadius.circular(20.0),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(icon, color: AppDarkColors.orangeColor),
            SizedBox(height: 10.0),

            Text(
              midTitle,
              style: TextTheme.of(context).headlineMedium!.copyWith(
                color: AppDarkColors.whiteColor,
                fontSize: 16,
              ),
            ),
            SizedBox(height: 10.0),

            Text(
              endTitle,
              style: TextTheme.of(context).headlineMedium!.copyWith(
                color: AppDarkColors.greyColor,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
