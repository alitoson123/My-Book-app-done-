import 'package:my_book_app_revission/features/home/data/models/book_model/book_model.dart';

class initialSearchBooksState extends SearchBooksStates {}

class loadingSearchBooksState extends SearchBooksStates {}

class successSearchBooksState extends SearchBooksStates {
 final List<BookModel> booksList;

  successSearchBooksState({required this.booksList});
}

class failureSearchBooksState extends SearchBooksStates {
  final String errorMessage;
  failureSearchBooksState({required this.errorMessage});
}

class SearchBooksStates {}
