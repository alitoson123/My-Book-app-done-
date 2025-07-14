import 'package:my_book_app_revission/features/home/data/models/book_model/book_model.dart';

class initialFeatureBooksState extends FeatureBooksStates {}

class loadingFeatureBooksState extends FeatureBooksStates {}

class successFeatureBooksState extends FeatureBooksStates {
 final List<BookModel> booksList;

  successFeatureBooksState({required this.booksList});
}

class failureFeatureBooksState extends FeatureBooksStates {
  final String errorMessage;
  failureFeatureBooksState({required this.errorMessage});
}

class FeatureBooksStates {}
