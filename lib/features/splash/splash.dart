import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iti_firebase/core/resources/app_colors.dart';
import 'package:iti_firebase/core/utils/context_extension.dart';
import 'package:iti_firebase/features/auth/login.dart';
import 'package:iti_firebase/features/home/home.dart';
import 'package:iti_firebase/features/splash/splash_cubit.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    _init();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SplashCubit, bool>(
      listener: (context, state) => state
          ? context.navigateReplacement(Home())
          : context.navigateReplacement(Login()),
      child: Scaffold(backgroundColor: AppColors.primaryColor),
    );
  }

  void _init() {
    Timer(const Duration(seconds: 3), () {
      context.read<SplashCubit>().init();
    });
  }
}
