import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/utils/themes/dark_theme.dart';
import 'package:news_app/features/favortie/cubit/favorites_cubit.dart';
import 'package:news_app/features/home/models/news_api_response.dart';

class FavoritedIcon extends StatelessWidget {
  const FavoritedIcon({super.key, required this.article});

  final Article article;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoritesCubit, FavoritesState>(
      buildWhen: (previous, current) => current is FavoriteLoaded,
      bloc: BlocProvider.of<FavoritesCubit>(context),
      builder: (context, state) {
        bool isFav = false;

        if (state is FavoriteLoaded) {
          isFav = state.article.any((item) => item.url == article.url);
        }

        return InkWell(
          onTap: () async =>
              await context.read<FavoritesCubit>().toggleFavorites(article),

          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppDarkColors.whiteColor,
            ),
            child: Padding(
              padding: const EdgeInsets.all(5.0),
              child: Icon(
                isFav ? Icons.favorite : Icons.favorite_border,
                color: AppDarkColors.redColor,
              ),
            ),
          ),
        );
      },
    );
  }
}
