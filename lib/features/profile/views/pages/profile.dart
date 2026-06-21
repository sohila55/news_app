import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/utils/routes/router.dart';
import 'package:news_app/core/utils/routes/routes.dart';
import 'package:news_app/core/utils/themes/dark_theme.dart';
import 'package:news_app/features/auth/cubit/auth_cubit.dart';
import 'package:news_app/features/auth/view/widgets/custom_button.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = BlocProvider.of<AuthCubit>(context);
    return BlocProvider(
      create: (context) => AuthCubit(),
      child: Scaffold(
        backgroundColor: AppDarkColors.deepNavyBlack,
        body: Column(
          children: [
            Center(
              child: BlocConsumer<AuthCubit, AuthState>(
                bloc: cubit,
                buildWhen: (previous, current) =>
                    current is AuthLogOut ||
                    current is AuthLoading ||
                    current is AuthError,
                listenWhen: (previous, current) =>
                    current is AuthError || current is AuthLogOut,
                listener: (context, state) {
                  if (state is AuthError) {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text(state.message)));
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
                    return CustomButton(isLoading: false);
                  }
                  return CustomButton(
                    title: 'Log out',
                    ontap: () async => await cubit.deleteUser(),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
