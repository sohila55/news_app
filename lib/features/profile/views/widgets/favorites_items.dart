import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/favortie/cubit/favorites_cubit.dart';
import 'package:news_app/features/profile/views/widgets/article_widget.dart';

class FavoritesItems extends StatelessWidget {
  const FavoritesItems({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    final cubit = BlocProvider.of<FavoritesCubit>(context);
    return BlocBuilder<FavoritesCubit, FavoritesState>(
      bloc: cubit,
      buildWhen: (previous, current) =>
          current is FavoriteLoaded ||
          current is FavoriteLoading ||
          current is FavoriteError,
      builder: (context, state) {
        if (state is FavoriteLoading) {
          return CircularProgressIndicator.adaptive();
        } else if (state is FavoriteLoaded) {
          return SizedBox(
            height: size.height * 0.25,
            child: ListView.separated(
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                final article = state.article[index];
                return articleWidget(
                  category: article.source?.name,
                  img: article.urlToImage,
                  title: article.title,
                );
              },
              separatorBuilder: (index, context) {
                return SizedBox(width: 12.0);
              },
              itemCount: state.article.length,
            ),
          );
        } else if (state is FavoriteError) {
          return Text(state.messege);
        } else {
          return SizedBox.shrink();
        }
      },
    );
  }
}
