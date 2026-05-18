import 'package:flutter/material.dart';
import 'package:iti_cu/features/home/presentation/widgets/home_app_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: HomeAppBar(),
      // body: Center(
      //   child: AppButton(
      //     label: 'Test',
      //     onPressed: () {
      //       FirebaseCrashlytics.instance.crash();
      //     },
      //   ),
      // ),
    );
  }
}
