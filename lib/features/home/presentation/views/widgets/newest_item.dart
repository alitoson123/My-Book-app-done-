import 'package:flutter/material.dart';
import 'package:my_book_app_revission/features/home/data/models/book_model/book_model.dart';
import 'package:my_book_app_revission/features/home/presentation/views/widgets/my_container.dart';
import 'package:my_book_app_revission/features/home/presentation/views/widgets/newest_book_details.dart';

class NewestItem extends StatelessWidget {
  const NewestItem({super.key, required this.books});
  final BookModel books;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 14, right: 10, top: 8, bottom: 5),
      child: Row(
        children: [
          MyContainer(
            myWidth: 100,
             books: books,
          ),
          NewestBookDetails(
            crossAxisAlignment: CrossAxisAlignment.start, books: books,
          ),
        ],
      ),
    );
  }
}
