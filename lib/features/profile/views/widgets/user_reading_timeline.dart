import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:news_app/core/utils/constants.dart';
import 'package:news_app/core/utils/themes/dark_theme.dart';

class UserReadingTimeLine extends StatelessWidget {
  const UserReadingTimeLine({super.key, required this.img});
  final String? img;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      width: double.infinity,
      margin: EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: AppDarkColors.orangeColor, width: 0.2),
        borderRadius: BorderRadius.circular(20.0),
        color: AppDarkColors.blackColor,
      ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CircleAvatar(
            backgroundColor: AppDarkColors.black2Color,
            backgroundImage: CachedNetworkImageProvider(
              img ?? AppConstants.placeholderImg,
            ),
          ),
          SizedBox(width: 16.0),

          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Curious Reader . Level 7',
                style: TextTheme.of(context).headlineLarge!.copyWith(
                  color: AppDarkColors.whiteColor,
                  fontSize: 16,
                ),
              ),

              SizedBox(height: 10.0),

              Text(
                '340/500 XP to next level',
                style: TextTheme.of(context).headlineLarge!.copyWith(
                  color: AppDarkColors.greyColor,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
