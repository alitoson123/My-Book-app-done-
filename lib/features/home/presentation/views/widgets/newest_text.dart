import 'package:flutter/material.dart';
import 'package:my_book_app_revission/core/constant.dart';

class NewestText extends StatelessWidget {
  const NewestText({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 14, top: 2),
      child: Text(
        'Newest books',
        style: style().textStyle20(),
      ),
    );
  }
}
