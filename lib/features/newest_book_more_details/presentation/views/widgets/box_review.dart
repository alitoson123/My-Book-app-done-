import 'package:flutter/material.dart';
import 'package:my_book_app_revission/core/constant.dart';
import 'package:my_book_app_revission/features/home/data/models/book_model/book_model.dart';
import 'package:url_launcher/url_launcher.dart';

class BoxReview extends StatelessWidget {
  const BoxReview({super.key, required this.books});
  final BookModel books;

  void _launchURL() async {
    final Uri uri = Uri.parse(books.volumeInfo.previewLink!);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch the url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _launchURL,
      child: Container(
        height: 50,
        width: 220,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Color(0xffF88B5F),
        ),
        child: Center(
          child: Text(
            'Preview',
            style: style().textStyle18().copyWith(color: Colors.white),
          ),
        ),
      ),
    );
  }
}
