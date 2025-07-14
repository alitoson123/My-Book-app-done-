import 'package:dartz/dartz.dart';
import 'package:my_book_app_revission/core/failure.dart';
import 'package:my_book_app_revission/features/home/data/models/book_model/book_model.dart';

abstract class HomeRepo {
  Future<Either<Failure, List<BookModel>>> fetchFeatureBooks();
  Future<Either<Failure, List<BookModel>>> fetchNewestBooks();
  Future<Either<Failure, List<BookModel>>> fetchSeachingBooks(
      {required String search});
}
