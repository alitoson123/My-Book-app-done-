import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_book_app_revission/features/home/data/repo/home_repo.dart';
import 'package:my_book_app_revission/features/home/presentation/view_model/feature_books_cubit/feature_books_states.dart';

class FeatureBooksCubit extends Cubit<FeatureBooksStates> {
  FeatureBooksCubit(this.homeRepo) : super(initialFeatureBooksState());
  final HomeRepo homeRepo;

  Future<void> fetchFeatureBooksMethod() async {
    emit(loadingFeatureBooksState());

    var data = await homeRepo.fetchFeatureBooks();

    data.fold(
      (failure) {
        emit(failureFeatureBooksState(errorMessage: failure.toString()));
      },
      (books) {
        emit(successFeatureBooksState(booksList: books));
      },
    );
  }
}
