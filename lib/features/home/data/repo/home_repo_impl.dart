import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:my_book_app_revission/core/api_fuction.dart';
import 'package:my_book_app_revission/core/failure.dart';
import 'package:my_book_app_revission/features/home/data/models/book_model/book_model.dart';
import 'package:my_book_app_revission/features/home/data/repo/home_repo.dart';

class HomeRepoImpl extends HomeRepo {
  @override
  Future<Either<Failure, List<BookModel>>> fetchFeatureBooks() async {
    try {
      Map<String, dynamic> data = await ApiFuction(dio: Dio()).getMethod(
          endpints: 'volumes?Filtering=free-ebooks&Sorting=relevance&q=sports');

      List<BookModel> ListOfData = [];

      for (var items in data['items']) {
        ListOfData.add(BookModel.fromJson(items));
      }

      return right(ListOfData);
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioException(e));
      } else {
        return left(ServerFailure(errMessage: e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, List<BookModel>>> fetchNewestBooks() async {
    try {
      Map<String, dynamic> data = await ApiFuction(dio: Dio()).getMethod(
          endpints: 'volumes?Filtering=free-ebooks&Sorting=newest&q=sports');

      List<BookModel> ListOfData = [];

      for (var items in data['items']) {
        ListOfData.add(BookModel.fromJson(items));
      }

      return right(ListOfData);
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioException(e));
      } else {
        return left(ServerFailure(errMessage: e.toString()));
      }
    }
  }


  Future<Either<Failure, List<BookModel>>> fetchSeachingBooks({required String search}) async {
    try {
      Map<String, dynamic> data = await ApiFuction(dio: Dio()).getMethod(
          endpints: 'volumes?Filtering=free-ebooks&Sorting=newest&q=$search');

      List<BookModel> ListOfData = [];

      for (var items in data['items']) {
        ListOfData.add(BookModel.fromJson(items));
      }

      return right(ListOfData);
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioException(e));
      } else {
        return left(ServerFailure(errMessage: e.toString()));
      }
    }
  }
}
