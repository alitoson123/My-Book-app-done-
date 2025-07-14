import 'package:flutter/material.dart';

class MynewestBookMoreDetailsAppBar extends StatelessWidget {
  const MynewestBookMoreDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 25, right: 10, left: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(Icons.close),
          Icon(Icons.shopping_cart),
        ],
      ),
    );
  }
}
