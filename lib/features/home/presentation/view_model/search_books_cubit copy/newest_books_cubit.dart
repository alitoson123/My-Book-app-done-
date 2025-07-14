import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_book_app_revission/features/home/data/repo/home_repo.dart';
import 'package:my_book_app_revission/features/home/presentation/view_model/search_books_cubit%20copy/newest_books_states.dart';

class SearchBooksCubit extends Cubit<SearchBooksStates> {
  SearchBooksCubit(this.homeRepo) : super(initialSearchBooksState());

  final HomeRepo homeRepo;

  Future<void> fetchSearchBooksMethod({required String search}) async {
    emit(loadingSearchBooksState());

    var data = await homeRepo.fetchSeachingBooks(search: search);

    data.fold(
      (failure) {
        emit(failureSearchBooksState(errorMessage: failure.toString()));
      },
      (books) {
        emit(successSearchBooksState(booksList: books));
      },
    );
  }
}
