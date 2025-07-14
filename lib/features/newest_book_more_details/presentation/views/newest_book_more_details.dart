import 'package:flutter/material.dart';
import 'package:my_book_app_revission/features/home/data/models/book_model/book_model.dart';
import 'package:my_book_app_revission/features/home/presentation/views/widgets/feature_list_view.dart';
import 'package:my_book_app_revission/features/home/presentation/views/widgets/newest_book_details.dart';
import 'package:my_book_app_revission/features/home/presentation/views/widgets/my_container.dart';
import 'package:my_book_app_revission/features/newest_book_more_details/presentation/views/widgets/box_review.dart';
import 'package:my_book_app_revission/features/newest_book_more_details/presentation/views/widgets/mynewest_book_more_details_app_bar.dart';
import 'package:my_book_app_revission/features/newest_book_more_details/presentation/views/widgets/text_youwouldlike.dart';

class NewestBookMoreDetails extends StatelessWidget {
  const NewestBookMoreDetails({super.key, required this.books});
  final BookModel books;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          MynewestBookMoreDetailsAppBar(),
          MyContainer(
            myheight: 250,
            myWidth: 170,
            books: books,
          ),
          NewestBookDetails(
            textAlign: TextAlign.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            books: books,
          ),
          BoxReview(
            books: books,
          ),
          SizedBox(
            height: 10,
          ),
          TextYouwouldlike(),
          FeatureListView(
            myHeight: 150,
          ),
        ],
      ),
    );
  }
}
