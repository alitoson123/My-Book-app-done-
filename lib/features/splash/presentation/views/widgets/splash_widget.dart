import 'package:flutter/material.dart';

class SplashWidget extends StatelessWidget {
  const SplashWidget({super.key, required this.animation});
  final Animation<Offset> animation;
  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: animation,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/Images/Flux_Dev_Create_a_standalone_logo_for_My_Books_featuring_bold__2.jpg',
              width: 150,
            ),
            Text('My free books')
          ],
        ),
      ),
    );
  }
}
