import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:news_app/core/utils/themes/dark_theme.dart';

class UserDataSection extends StatelessWidget {
  const UserDataSection({
    super.key,
    required this.createdAt,
    required this.name,
    required this.email,
  });
  final String createdAt;
  final String name;
  final String email;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Member since $createdAt',
              style: TextTheme.of(context).headlineMedium!.copyWith(
                color: AppDarkColors.greyColor,
                fontSize: 16,
              ),
            ),
            SizedBox(height: 10.0),

            Text(
              name,
              style: TextTheme.of(context).headlineLarge!.copyWith(
                color: AppDarkColors.whiteColor,
                fontSize: 20,
              ),
            ),
            SizedBox(height: 10.0),

            Text(
              email,
              style: TextTheme.of(context).headlineMedium!.copyWith(
                color: AppDarkColors.greyColor,
                fontSize: 18,
              ),
            ),

            SizedBox(height: 10.0),
          ],
        ),

        Spacer(),
        InkWell(
          onTap: () {},
          child: CircleAvatar(
            backgroundColor: AppDarkColors.transperantColor,
            child: Icon(
              Icons.settings,
              color: AppDarkColors.whiteColor,
              size: 20.0,
            ),
          ),
        ),
      ],
    );
  }
}
