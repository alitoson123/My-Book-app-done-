import 'package:my_book_app_revission/features/home/data/models/book_model/book_model.dart';

class initialNewestBooksState extends NewestBooksStates {}

class loadingNewestBooksState extends NewestBooksStates {}

class successNewestBooksState extends NewestBooksStates {
 final List<BookModel> booksList;

  successNewestBooksState({required this.booksList});
}

class failureNewestBooksState extends NewestBooksStates {
  final String errorMessage;
  failureNewestBooksState({required this.errorMessage});
}

class NewestBooksStates {}
