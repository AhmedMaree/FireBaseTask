import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:iti_cu/core/constants/ui_constants.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int pageIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: UiConstants.navItems[pageIndex].child),
      bottomNavigationBar: BottomNavigationBar(
        onTap: (value) {
          setState(() {
            pageIndex = value;
          });
        },
        currentIndex: pageIndex,
        items: UiConstants.navItems
            .map(
              (e) => BottomNavigationBarItem(
                icon: SvgPicture.asset(e.icon),
                label: e.label,
              ),
            )
            .toList(),
      ),
    );
  }
}
