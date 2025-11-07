import "package:appifylab/app_export.dart";
import "package:dartz/dartz.dart";

abstract class ILoginRepository {
  Future<Either<Failure, LoginModel>> login({required String email, required String password, required String url});
}