import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/utils/routes/routes.dart';
import 'package:news_app/core/utils/themes/dark_theme.dart';
import 'package:news_app/core/view/widgets/article_widget.dart';
import 'package:news_app/features/favortie/cubit/favorites_cubit.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).popAndPushNamed(AppRoutes.home);
          },
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: AppDarkColors.orangeColor,
          ),
        ),

        backgroundColor: AppDarkColors.blackColor,
        elevation: 0.0,
      ),
      backgroundColor: AppDarkColors.deepNavyBlack,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: BlocBuilder<FavoritesCubit, FavoritesState>(
            bloc: BlocProvider.of<FavoritesCubit>(context),
            buildWhen: (previous, current) =>
                current is FavoriteLoading ||
                current is FavoriteLoaded ||
                current is FavoriteError,
            builder: (context, state) {
              if (state is FavoriteLoading) {
                return Center(child: CircularProgressIndicator());
              } else if (state is FavoriteLoaded) {
                if (state.article.isEmpty) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,

                    children: [
                      Text(
                        'Favorite',
                        style: TextTheme.of(context).headlineMedium!.copyWith(
                          color: AppDarkColors.whiteColor,
                        ),
                      ),
                      SizedBox(height: 16.0),
                      Text(
                        'Your Collection',
                        style: TextTheme.of(
                          context,
                        ).titleLarge!.copyWith(color: AppDarkColors.grey2Color),
                      ),
                      SizedBox(height: 20.0),
                      Center(
                        child: CircleAvatar(
                          backgroundColor: AppDarkColors.greyColor,
                          child: Icon(
                            Icons.favorite_border,
                            color: AppDarkColors.grey2Color,
                            size: 25,
                          ),
                        ),
                      ),
                      SizedBox(height: 20.0),
                      Center(
                        child: Text(
                          'Tap the bookmark icon on any article\n to save it here for later',
                          style: TextTheme.of(context).bodyMedium!.copyWith(
                            color: AppDarkColors.greyColor,
                          ),
                        ),
                      ),
                    ],
                  );
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Favorite',
                      style: TextTheme.of(context).headlineMedium!.copyWith(
                        color: AppDarkColors.whiteColor,
                      ),
                    ),
                    SizedBox(height: 16.0),
                    Text(
                      'Your Collection',
                      style: TextTheme.of(
                        context,
                      ).titleLarge!.copyWith(color: AppDarkColors.grey2Color),
                    ),
                    Expanded(
                      child: ListView.separated(
                        itemBuilder: (context, index) {
                          return ArticleWidget(article: state.article[index]);
                        },
                        separatorBuilder: (context, index) {
                          return SizedBox(height: 20.0);
                        },
                        itemCount: state.article.length,
                      ),
                    ),
                  ],
                );
              } else if (state is FavoriteError) {
                return Center(child: Text(state.messege));
              } else {
                return SizedBox.shrink();
              }
            },
          ),
        ),
      ),
    );
  }
}
