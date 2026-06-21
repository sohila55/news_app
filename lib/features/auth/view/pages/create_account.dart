import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:news_app/core/utils/constants.dart';
import 'package:news_app/core/utils/routes/routes.dart';
import 'package:news_app/core/utils/themes/dark_theme.dart';
import 'package:news_app/features/auth/cubit/auth_cubit.dart';
import 'package:news_app/features/auth/view/widgets/custom_button.dart';
import 'package:news_app/features/auth/view/widgets/custom_form_field.dart';
import 'package:news_app/features/auth/view/widgets/custom_signing_button.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  late TextEditingController email;
  late TextEditingController name;

  late TextEditingController password;

  GlobalKey<FormState> formState = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    email = TextEditingController();
    name = TextEditingController();

    password = TextEditingController();
  }

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    name.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = BlocProvider.of<AuthCubit>(context);

    return SafeArea(
      child: Scaffold(
        backgroundColor: AppDarkColors.blackColor,
        body: Form(
          key: formState,
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 20.0,
                horizontal: 20.0,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Join Pulse',
                    style: TextTheme.of(context).bodyMedium!.copyWith(
                      color: AppDarkColors.orangeColor,
                      fontSize: 16.0,
                    ),
                  ),

                  SizedBox(height: 10.0),

                  Text(
                    'Create your reading account',
                    style: TextTheme.of(context).bodyMedium!.copyWith(
                      color: AppDarkColors.whiteColor,
                      fontSize: 22.0,
                    ),
                  ),

                  SizedBox(height: 16.0),
                  Text(
                    'Free forever. Sync across devices, follow topics, and build your editorial library.',
                    style: TextTheme.of(context).bodyMedium!.copyWith(
                      color: AppDarkColors.greyColor,
                      fontSize: 14.0,
                    ),
                  ),

                  SizedBox(height: 16.0),

                  CustomFormField(
                    controller: name,
                    hint: 'User Name',
                    max: 19,
                    obsecure: false,
                    validator: () {},
                    suffixIcon: Icons.abc_sharp,
                  ),

                  SizedBox(height: 16.0),

                  CustomFormField(
                    controller: email,
                    hint: 'Email address',
                    max: 19,
                    obsecure: false,
                    validator: () {},
                    suffixIcon: Icons.email,
                  ),

                  SizedBox(height: 16.0),

                  CustomFormField(
                    controller: password,
                    hint: 'password',
                    max: 19,
                    obsecure: false,
                    validator: () {},
                    suffixIcon: Icons.password,
                  ),
                  SizedBox(height: 16.0),

                  Align(
                    alignment: Alignment.topRight,
                    child: Text(
                      'forget password?',
                      style: TextTheme.of(context).bodyMedium!.copyWith(
                        color: AppDarkColors.greyColor,
                        fontSize: 18.0,
                      ),
                    ),
                  ),

                  SizedBox(height: 16.0),
                  BlocConsumer<AuthCubit, AuthState>(
                    bloc: cubit,
                    buildWhen: (previous, current) =>
                        current is AuthLoaded ||
                        current is AuthError ||
                        current is AuthLoading,
                    listenWhen: (previous, current) =>
                        current is AuthError || current is AuthLoaded,
                    listener: (context, state) {
                      if (state is AuthError) {
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(SnackBar(content: Text(state.message)));
                      } else if (state is AuthLoaded) {
                        Navigator.of(context).pushNamedAndRemoveUntil(
                          AppRoutes.home,
                          (route) => false,
                        );
                      }
                    },
                    builder: (context, state) {
                      if (state is AuthLoading) {
                        return CustomButton(isLoading: true);
                      }
                      return CustomButton(
                        ontap: () async {
                          await cubit.signUp(
                            password.text,
                            email.text,
                            name.text,
                          );
                        },
                        title: 'Create account ',
                      );
                    },
                  ),
                  SizedBox(height: 16.0),

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Divider(
                          color: AppDarkColors.greyColor,
                          endIndent: 5.0,
                          thickness: 1.0,
                          indent: 5.0,
                        ),
                      ),

                      Text(
                        'Or continue with',
                        style: TextTheme.of(context).bodyMedium!.copyWith(
                          color: AppDarkColors.greyColor,
                          fontSize: 14.0,
                        ),
                      ),
                      Expanded(
                        child: Divider(
                          color: AppDarkColors.greyColor,
                          endIndent: 5.0,
                          thickness: 1.0,
                          indent: 5.0,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 16.0),

                  CustomSigninButton(
                    ontap: () {},
                    imgUrl: AppConstants.googleIcon,
                  ),
                  SizedBox(height: 16.0),

                  CustomSigninButton(
                    ontap: () {},
                    imgUrl: AppConstants.facebookIcon,
                  ),

                  SizedBox(height: 16.0),

                  Center(
                    child: InkWell(
                      onTap: () {
                        Navigator.pushNamed(context, AppRoutes.login);
                      },
                      child: Text.rich(
                        TextSpan(
                          children: [
                            const TextSpan(
                              text: 'have an account? ',
                              style: TextStyle(color: AppDarkColors.greyColor),
                            ),
                            TextSpan(
                              text: 'Sign in',
                              style: TextStyle(
                                color: AppDarkColors.orangeColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
