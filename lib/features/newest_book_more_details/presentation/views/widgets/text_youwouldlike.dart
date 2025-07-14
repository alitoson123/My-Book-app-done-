import 'package:flutter/material.dart';
import 'package:my_book_app_revission/core/constant.dart';

class TextYouwouldlike extends StatelessWidget {
  const TextYouwouldlike({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            'You would like :',
            style: style().textStyle18(),
          ),
        ),
      ],
    );
  }
}
