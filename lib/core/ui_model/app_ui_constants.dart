import 'package:flutter/material.dart';
import 'package:iti_firebase/core/ui_model/nav_item.dart';
import 'package:iti_firebase/features/profile/profile.dart';
import 'package:iti_firebase/features/social/posts/presentation/view/posts_screen.dart';

class AppUiConstants {
  AppUiConstants._();

  static List<NavItem> items = [
    NavItem(title: 'Home', icon: Icons.home, route: Container()),
    NavItem(title: 'Posts', icon: Icons.post_add, route: PostsScreen()),
    NavItem(title: 'Profile', icon: Icons.person, route: Profile()),
  ];
}
