import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iti_firebase/core/common_widgets/app_rich_text.dart';
import 'package:iti_firebase/core/common_widgets/app_text_field.dart';
import 'package:iti_firebase/core/resources/app_button_style.dart';
import 'package:iti_firebase/core/resources/app_colors.dart';
import 'package:iti_firebase/core/resources/app_text_style.dart';
import 'package:iti_firebase/core/utils/app_validation.dart';
import 'package:iti_firebase/core/utils/context_extension.dart';
import 'package:iti_firebase/features/auth/cubit/auth_cubit.dart';
import 'package:iti_firebase/features/auth/cubit/auth_state.dart';
import 'package:iti_firebase/features/home/home.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Text(
                  'Welcome back!',
                  style: AppTextStyle.darkGreyColor24ExtraBold,
                ),
                SizedBox(height: 16),
                AppTextField(
                  validator: (value) => AppValidation.validateEmail(value),
                  label: 'Email',
                  hint: 'Enter your email',
                  controller: _emailController,
                ),
                SizedBox(height: 8),
                AppTextField(
                  validator: (value) => AppValidation.validatePassword(value),
                  label: 'Password',
                  hint: 'Enter your password',
                  isPassword: true,
                  controller: _passwordController,
                ),
                SizedBox(height: 60),
                BlocConsumer<AuthCubit, AuthState>(
                  builder: (context, state) {
                    if (state is AuthLoading) {
                      return CircularProgressIndicator();
                    } else {
                      return ElevatedButton(
                        onPressed: () {
                          context.read<AuthCubit>().login(
                            _emailController.text,
                            _passwordController.text,
                          );
                        },
                        style: AppButtonStyle.primaryButtonStyle,
                        child: Text(
                          'Sign In',
                          style: AppTextStyle.whiteColor16Bold,
                        ),
                      );
                    }
                  },
                  listenWhen: (previous, current) =>
                      current is AuthSuccess || current is AuthFailure,
                  listener: (context, state) {
                    if (state is AuthSuccess) {
                      //Show success message or navigate to home screen
                      context.showSnackBar('Welcome ${state.user!.email!}');
                      Future.delayed(Duration(milliseconds: 500), () {
                        if (!context.mounted) return;
                        context.navigateReplacement(const Home());
                      });
                    } else {
                      //Show error message
                      context.showSnackBar((state as AuthFailure).errorMessage);
                    }
                  },
                ),
                SizedBox(height: 20),
                AppRichText(
                  originalText: 'Don\'t have an account? ',
                  originalTextStyle: AppTextStyle.darkGreyColor14Medium,
                  highlightedText: 'Sign Up Now',
                  highlightedTextStyle: AppTextStyle.darkGreyColor14Medium
                      .copyWith(color: AppColors.primaryColor),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
