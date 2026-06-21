import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:news_app/core/utils/constants.dart';
import 'package:news_app/core/utils/themes/dark_theme.dart';

class CustomSigninButton extends StatelessWidget {
  const CustomSigninButton({
    super.key,
    required this.ontap,
    required this.imgUrl,
  });
  final VoidCallback ontap;
  final String imgUrl;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onHover: (value) {},
      style: ElevatedButton.styleFrom(
        backgroundColor: AppDarkColors.black2Color,
        foregroundColor: AppDarkColors.whiteColor,
        fixedSize: Size(double.infinity, 50),
        elevation: 12.0,
      ),

      onPressed: ontap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CachedNetworkImage(
            imageUrl: imgUrl,
            fit: BoxFit.cover,
            height: 20,
            width: 20,
          ),
          SizedBox(width: 10.0),

          Text(
            'Continue with google',
            style: TextTheme.of(context).bodyMedium!.copyWith(
              color: AppDarkColors.greyColor,
              fontSize: 18.0,
            ),
          ),
        ],
      ),
    );
  }
}
