import 'package:dio/dio.dart';

class ApiFuction {
  final String baseUrl = 'https://www.googleapis.com/books/v1/';
  final Dio dio;
  ApiFuction({required this.dio});
  Future<Map<String, dynamic>> getMethod({required String endpints}) async {
    var response = await dio.get('$baseUrl$endpints');
    Map<String, dynamic> data = response.data;

    return data;
  }
}
