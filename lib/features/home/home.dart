import 'package:flutter/material.dart';
import 'package:iti_firebase/core/ui_model/app_ui_constants.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int selectedPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        onTap: (value) {
          setState(() {
            selectedPage = value;
          });
        },
        items: AppUiConstants.items
            .map(
              (e) =>
                  BottomNavigationBarItem(icon: Icon(e.icon), label: e.title),
            )
            .toList(),
      ),
      body: AppUiConstants.items[selectedPage].route,
    );
  }
}
