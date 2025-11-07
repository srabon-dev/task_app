import 'package:dartz/dartz.dart';
import '../../../../app_export.dart';

class ApiClient extends IApiClient{
  final Dio dio;
  ApiClient({required this.dio});

  Map<String, String> _headers({String? token}) {
    final headers = <String, String>{};

    if (token != null) {
      headers['Authorization'] = "Bearer $token";
    }
    return headers;
  }

  @override
  Future<Either<Failure, Response>> get({
    required String url,
    String? token,
  }) async {
    try {
      debugPrint("URL: $url / $token");
      final response = await dio.get(
        url,
        options: Options(headers: _headers(token: token)),
      );
      debugPrint("URL: $url / ${response.statusCode} / ${response.data}");
      return Right(response);
    } catch (e) {
      return Left(Failure(message: "Something want wrong", code: 404));
    }
  }

  @override
  Future<Either<Failure, Response>> post({
    required String url,
    required Map<String, dynamic> body,
    String? token,
  }) async {
    try {
      debugPrint("URL: $url / $body / $token");
      final response = await dio.post(
        url,
        data: body,
        options: Options(headers: _headers(token: token)),
      );
      debugPrint("URL: $url / ${response.statusCode} / ${response.data}");
      return Right(response);
    } catch (e) {
      return Left(Failure(message: "Something want wrong", code: 404));
    }
  }
}


class Failure {
  final String message;
  final int code;

  Failure({required this.message, required this.code});
}
