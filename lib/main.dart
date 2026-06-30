import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/models/article.dart';
import 'package:news_app/core/models/article_adapter.dart';
import 'package:news_app/core/models/source_adapter.dart';
import 'package:news_app/core/utils/constants.dart';
import 'package:news_app/core/utils/routes/router.dart';
import 'package:news_app/core/utils/routes/routes.dart';
import 'package:news_app/core/utils/themes/dark_theme.dart';
import 'package:news_app/features/auth/cubit/auth_cubit.dart';
import 'package:news_app/features/favortie/cubit/favorites_cubit.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:news_app/features/reading_history/cubit/reading_history_cubit.dart';
import 'package:news_app/features/reading_history/models/reading_history_adapter.dart';
import 'package:news_app/features/reading_history/models/reading_history_model.dart';
import 'package:news_app/features/streak/cubit/streak_cubit.dart';
import 'package:news_app/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter(); // sets up Hive in app documents directory
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // register all adapters BEFORE opening any box
  // source registeration first , becouse article adapter depends on source adapter
  Hive.registerAdapter(SourceAdapter());
  Hive.registerAdapter(ArticleAdapter());
  Hive.registerAdapter(ReadingHistoryAdapter());

  // open boxes you need immediately at startup

  await Hive.openBox<Article>('favorites');
  // await Hive.openBox<ReadingHistoryModel>('reading_history_$uid');
  // ✅ guard against double-opening
  if (!Hive.isBoxOpen('user')) {
    await Hive.openBox('user');
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) {
            final cubit = FavoritesCubit();
            cubit.getFavorites();
            return cubit;
          },
        ),
        BlocProvider(
          create: (context) {
            final cubit = AuthCubit();
            cubit.checkUser();
            return cubit;
          },
        ),

        BlocProvider<ReadingHistoryCubit>(
          create: (context) {
            final authState = context.read<AuthCubit>().state;
            if (authState is AuthLoaded) {
              return ReadingHistoryCubit(userId: authState.user.uid)
                ..loadHistory();
            }
            return ReadingHistoryCubit(userId: ''); // fallback, won't be used
          },
        ),

        BlocProvider(
          create: (context) {
            return StreakCubit(
              repository: context.read<ReadingHistoryCubit>().repository,
            )..loadStreak();
          },
        ),
      ],
      child: Builder(
        builder: (context) {
          return BlocBuilder<AuthCubit, AuthState>(
            bloc: BlocProvider.of<AuthCubit>(context),
            buildWhen: (previous, current) =>
                current is AuthLoaded || current is AuthInitial,
            builder: (context, state) {
              return MaterialApp(
                debugShowCheckedModeBanner: false,

                title: AppConstants.appName,
                theme: ThemeData(primaryColor: AppDarkColors.blackColor),
                onGenerateRoute: AppRouter.onGenerateRoute,
                initialRoute: state is AuthLoaded
                    ? AppRoutes.home
                    : AppRoutes.login,
              );
            },
          );
        },
      ),
    );
  }
}
