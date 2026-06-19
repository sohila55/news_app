import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/models/article.dart';
import 'package:news_app/core/models/article_adapter.dart';
import 'package:news_app/core/models/source_adapter.dart';
import 'package:news_app/core/utils/constants.dart';
import 'package:news_app/core/utils/routes/router.dart';
import 'package:news_app/core/utils/routes/routes.dart';
import 'package:news_app/core/utils/themes/dark_theme.dart';
import 'package:news_app/features/favortie/cubit/favorites_cubit.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter(); // sets up Hive in app documents directory

  // register all adapters BEFORE opening any box
  // source registeration first , becouse article adapter depends on source adapter
  Hive.registerAdapter(SourceAdapter());
  Hive.registerAdapter(ArticleAdapter());

  // open boxes you need immediately at startup

  await Hive.openBox<Article>('favorites');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final cubit = FavoritesCubit();
        cubit.getFavorites();
        return cubit;
      },
      child: MaterialApp(
        debugShowCheckedModeBanner: false,

        title: AppConstants.appName,
        theme: ThemeData(primaryColor: AppDarkColors.blackColor),
        onGenerateRoute: AppRouter.onGenerateRoute,
        initialRoute: AppRoutes.home,
      ),
    );
  }
}
