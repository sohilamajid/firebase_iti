import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iti_firebase/core/resources/app_colors.dart';
import 'package:iti_firebase/features/auth/cubit/auth_cubit.dart';
import 'package:iti_firebase/features/chat/cubit/chat_cubit.dart';
import 'package:iti_firebase/features/profile/cubit/profile_cubit.dart';
import 'package:iti_firebase/features/social/comments/cubit/comments_cubit.dart';
import 'package:iti_firebase/features/social/posts/cubit/posts_cubit.dart';
import 'package:iti_firebase/features/splash/splash.dart';
import 'package:iti_firebase/features/splash/splash_cubit.dart';
import 'package:iti_firebase/services/firebase_firestore_post_service.dart';

GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class MyApp extends StatelessWidget {
  final FirebaseFirestorePostService postService;

  const MyApp({super.key, required this.postService});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AuthCubit()),
        BlocProvider(create: (context) => SplashCubit()),
        BlocProvider(create: (context) => ChatCubit()..loadMessages()),
        BlocProvider(create: (context) => ProfileCubit()..loadUserProfile()),
        BlocProvider(create: (context) => PostCubit(postService)),
        BlocProvider(create: (context) => CommentsCubit(postService)),
      ],
      child: MaterialApp(
        navigatorKey: navigatorKey,
        theme: ThemeData(scaffoldBackgroundColor: AppColors.whiteColor),
        home: Splash(),
      ),
    );
  }
}
