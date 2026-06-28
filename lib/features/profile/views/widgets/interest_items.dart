import 'package:flutter/material.dart';
import 'package:news_app/core/utils/themes/dark_theme.dart';

class InterestItems extends StatelessWidget {
  const InterestItems({super.key});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      runSpacing: 12.0,
      spacing: 12.0,
      direction: Axis.horizontal,

      children: [
        Container(
          padding: EdgeInsets.symmetric(vertical: 10.0, horizontal: 16.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25.0),
            color: AppDarkColors.orangeColor,
          ),

          child: Text(
            'Tech',
            style: TextTheme.of(context).headlineLarge!.copyWith(
              color: AppDarkColors.whiteColor,
              fontSize: 16,
            ),
          ),
        ),
      ],
    );
  }
}
