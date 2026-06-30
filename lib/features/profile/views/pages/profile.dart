import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:news_app/core/utils/routes/routes.dart';
import 'package:news_app/core/utils/themes/dark_theme.dart';
import 'package:news_app/features/auth/cubit/auth_cubit.dart';
import 'package:news_app/features/profile/views/widgets/cudtom_signoutandedit_button.dart';
import 'package:news_app/features/profile/views/widgets/favorites_items.dart';
import 'package:news_app/features/profile/views/widgets/interest_items.dart';
import 'package:news_app/features/profile/views/widgets/readingstreak_and_timespent.dart';
import 'package:news_app/features/profile/views/widgets/user_data_section.dart';
import 'package:news_app/features/profile/views/widgets/user_reading_timeline.dart';
import 'package:news_app/features/reading_history/cubit/reading_history_cubit.dart';
import 'package:news_app/features/streak/cubit/streak_cubit.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  void initState() {
    super.initState();
    context.read<StreakCubit>().loadStreak();
    context.read<ReadingHistoryCubit>().loadHistory();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = BlocProvider.of<AuthCubit>(context);
    // final String data = DateFormat('MMM,d,y').format(DateTime.parse(user.createdAt.toString()))
    return Scaffold(
      backgroundColor: AppDarkColors.deepNavyBlack,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 20.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BlocBuilder<AuthCubit, AuthState>(
                  bloc: cubit,
                  buildWhen: (previous, current) =>
                      current is AuthLoaded ||
                      current is AuthLoading ||
                      current is AuthError,
                  builder: (context, state) {
                    if (state is AuthLoaded) {
                      final users = state.user;
                      return Column(
                        children: [
                          UserDataSection(
                            createdAt: DateFormat('MMM,d,y').format(
                              DateTime.parse(users.createdAt.toString()),
                            ),
                            email: users.email,
                            name: users.name,
                          ),
                          SizedBox(height: 12.0),
                          UserReadingTimeLine(img: users.image),
                        ],
                      );
                    } else if (state is AuthLoading) {
                      return CircularProgressIndicator();
                    } else if (state is AuthError) {
                      return Text(state.message);
                    }
                    return SizedBox.shrink();
                  },
                ),

                SizedBox(height: 12.0),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    BlocBuilder<ReadingHistoryCubit, ReadingHistoryState>(
                      builder: (context, state) {
                        final minutes = state is ReadingHistoryLoaded
                            ? state.readingHistory.fold(
                                0,
                                (sum, item) => sum + item.readingMinutes,
                              )
                            : 0;
                        final display = minutes >= 60
                            ? '${(minutes / 60).floor()}h'
                            : '${minutes}m';
                        return ReadingStreakAndTimeSpent(
                          endTitle: 'Read time',
                          icon: Icons.hourglass_bottom_outlined,
                          midTitle: display,
                        );
                      },
                    ),
                    BlocBuilder<StreakCubit, StreakState>(
                      builder: (context, state) {
                        if (state is StreakLoaded) {
                          return ReadingStreakAndTimeSpent(
                            endTitle: 'Streak',
                            icon: Icons.stream,
                            midTitle: '${state.streak}',
                          );
                        }
                        return ReadingStreakAndTimeSpent(
                          endTitle: 'Streak',
                          icon: Icons.stream,
                          midTitle: '0',
                        );
                      },
                    ),
                    ReadingStreakAndTimeSpent(
                      endTitle: 'Badges',
                      icon: Icons.badge_outlined,
                      midTitle: '12',
                    ),
                  ],
                ),

                SizedBox(height: 12.0),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CudtomSignoutandeditButton(
                      icon: Icons.edit,
                      onpressed: () {},
                      title: 'Edit profile',
                    ),

                    BlocConsumer<AuthCubit, AuthState>(
                      bloc: cubit,
                      buildWhen: (previous, current) =>
                          current is AuthLogOut ||
                          current is AuthLoading ||
                          current is AuthError,
                      listenWhen: (previous, current) =>
                          current is AuthError || current is AuthLogOut,
                      listener: (context, state) {
                        if (state is AuthError) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(state.message)),
                          );
                        } else if (state is AuthLogOut) {
                          Navigator.of(
                            context,
                            rootNavigator: true,
                          ).pushNamedAndRemoveUntil(
                            AppRoutes.login,
                            (route) => false,
                          );
                        }
                      },
                      builder: (context, state) {
                        if (state is AuthLoading) {
                          return CudtomSignoutandeditButton(isLoading: true);
                        }
                        return CudtomSignoutandeditButton(
                          icon: Icons.login,
                          onpressed: () async => await cubit.deleteUser(),
                          title: 'Sign out',
                        );
                      },
                    ),
                  ],
                ),
                SizedBox(height: 16.0),

                Text(
                  'Your intersts',
                  style: TextTheme.of(context).headlineLarge!.copyWith(
                    color: AppDarkColors.whiteColor,
                    fontSize: 18,
                  ),
                ),
                SizedBox(height: 12.0),
                InterestItems(),
                SizedBox(height: 12.0),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Favorites',
                      style: TextTheme.of(context).headlineLarge!.copyWith(
                        color: AppDarkColors.whiteColor,
                        fontSize: 20,
                      ),
                    ),
                    Text(
                      'See All',
                      style: TextTheme.of(context).headlineLarge!.copyWith(
                        color: AppDarkColors.orangeColor,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 12.0),

                FavoritesItems(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
