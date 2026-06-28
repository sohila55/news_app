///////////////////////////////////////////////////////////
// This file is used to manage all the routes in the application.
// It contains router Function onGenerateRoute which is used to generate the routes based on the route name.
// It also contains a class AppRoutes which is used to define all the route names in the application.
///////// //////////////////////////////////////////////////
//// Example usage:
//// MaterialApp(
////   onGenerateRoute: AppRouter.onGenerateRoute,
////   initialRoute: AppRoutes.home,
////   // other properties
//// )
//// This file is used to manage all the routes in the application.
//// It contains router Function onGenerateRoute which is used to generate the routes based on the route name.
//// It also contains a class AppRoutes which is used to define all the route names in the application.

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/models/article.dart';
import 'package:news_app/core/utils/routes/routes.dart';
import 'package:news_app/features/auth/view/pages/create_account.dart';
import 'package:news_app/features/auth/view/pages/login.dart';
import 'package:news_app/features/profile/views/pages/profile.dart';
import 'package:news_app/features/favortie/views/pages/favorite.dart';
import 'package:news_app/features/home/views/pages/article_details.dart';
import 'package:news_app/features/home/views/pages/home.dart';
import 'package:news_app/features/search/cubit/search_cubit.dart';
import 'package:news_app/features/search/views/pages/search.dart';

class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings setting) {
    switch (setting.name) {
      case AppRoutes.home:
        return MaterialPageRoute(builder: (_) => Home(), settings: setting);

      case AppRoutes.article_details:
        final article = setting.arguments as Article;
        return MaterialPageRoute(
          builder: (_) => ArticleDetails(article: article),
          settings: setting,
        );

      case AppRoutes.search:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => SearchCubit(),
            child: SearchPage(),
          ),
          settings: setting,
        );
      case AppRoutes.favorite:
        return MaterialPageRoute(
          builder: (_) => FavoritePage(),
          settings: setting,
        );
      case AppRoutes.login:
        return MaterialPageRoute(builder: (_) => Login(), settings: setting);
      case AppRoutes.signUp:
        return MaterialPageRoute(builder: (_) => SignUp(), settings: setting);

      case AppRoutes.profile:
        return MaterialPageRoute(
          builder: (_) => ProfilePage(),
          settings: setting,
        );

      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text("No Route Found"))),
        );
    }
  }
}
