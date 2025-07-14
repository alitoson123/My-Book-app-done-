import 'package:flutter/material.dart';
import 'package:my_book_app_revission/core/constant.dart';
import 'package:my_book_app_revission/features/home/data/models/book_model/book_model.dart';

class NewestBookDetails extends StatelessWidget {
  const NewestBookDetails(
      {super.key,
      required this.crossAxisAlignment,
      required this.books,
      this.textAlign = TextAlign.start});
  final CrossAxisAlignment crossAxisAlignment;
  final BookModel books;
  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: crossAxisAlignment,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: SizedBox(
              width: 250,
              child: Text(
                books.volumeInfo.title!,
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
                textAlign: textAlign,
                style: style()
                    .textStyle20()
                    .copyWith(fontFamily: 'PlayfairDisplay'),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Opacity(
              opacity: .6,
              child: SizedBox(
                width: 250,
                child: Text(
                  books.volumeInfo.authors?[0] ?? 'author not found',
                  style: style().textStyle18(),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  textAlign: textAlign,
                ),
              ),
            ),
          ),
          Opacity(
            opacity: .6,
            child: SizedBox(
              width: 250,
              child: Text(
                books.volumeInfo.categories?[0] ?? 'category not found',
                style: style().textStyle18(),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
                textAlign: textAlign,
              ),
            ),
          )
        ],
      ),
    );
  }
}
