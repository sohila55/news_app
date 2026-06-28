import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:news_app/core/utils/constants.dart';
import 'package:news_app/core/utils/themes/dark_theme.dart';

class articleWidget extends StatelessWidget {
  const articleWidget({
    super.key,
    required this.img,
    required this.title,
    required this.category,
  });
  final String? img;
  final String? title;
  final String? category;
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Container(
      height: size.height * 0.25,
      width: size.width * 0.5,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.0),
        image: DecorationImage(
          fit: BoxFit.fill,
          image: CachedNetworkImageProvider(img ?? AppConstants.placeholderImg),
        ),
      ),

      child: Stack(
        children: [
          Positioned(
            bottom: 0.0,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.0),
                color: AppDarkColors.black2Color,
              ),
              height: MediaQuery.of(context).size.height * 0.15,
              width: MediaQuery.of(context).size.width,
              child: Padding(
                padding: const EdgeInsets.all(14.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      category ?? '',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextTheme.of(context).labelLarge!.copyWith(
                        color: AppDarkColors.orangeColor,
                        fontSize: 16.0,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 10),

                    Text(
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      title ?? '',
                      style: TextTheme.of(context).labelLarge!.copyWith(
                        color: AppDarkColors.whiteColor,
                        fontSize: 14.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
