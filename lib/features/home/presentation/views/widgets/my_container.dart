import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_book_app_revission/features/home/data/models/book_model/book_model.dart';
import 'package:my_book_app_revission/features/home/presentation/view_model/feature_books_cubit/feature_books_cubit.dart';

class MyContainer extends StatelessWidget {
  const MyContainer({super.key, this.myWidth, required this.books, this.myheight});
  final double? myWidth;
  final double? myheight;
  final BookModel books;
  @override
  Widget build(BuildContext context) {
    BlocProvider.of<FeatureBooksCubit>(context).fetchFeatureBooksMethod;
    return SizedBox(
      width: myWidth,
      height: myheight,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Image.network(
         books.volumeInfo.imageLinks.thumbnail,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
