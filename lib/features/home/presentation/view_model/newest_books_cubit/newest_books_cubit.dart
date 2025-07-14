import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_book_app_revission/features/home/data/repo/home_repo.dart';
import 'package:my_book_app_revission/features/home/presentation/view_model/newest_books_cubit/newest_books_states.dart';

class NewestBooksCubit extends Cubit<NewestBooksStates> {
  NewestBooksCubit(this.homeRepo) : super(initialNewestBooksState());

  final HomeRepo homeRepo;

  Future<void> fetchNewestBooksMethod() async {
    emit(loadingNewestBooksState());

    var data = await homeRepo.fetchNewestBooks();

    data.fold(
      (failure) {
        emit(failureNewestBooksState(errorMessage: failure.toString()));
      },
      (books) {
        emit(successNewestBooksState(booksList: books));
      },
    );
  }
}
