import 'package:dartz/dartz.dart';
import '../../../app_export.dart';

abstract class IApiClient {
  Future<Either<Failure, Response>> get({
    required String url,
    String? token,
  });

  Future<Either<Failure, Response>> post({
    required String url,
    required Map<String, dynamic> body,
    String? token,
  });
}
