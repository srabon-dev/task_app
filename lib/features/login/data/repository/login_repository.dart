import 'package:appifylab/app_export.dart';
import 'package:dartz/dartz.dart';

class LoginRepository extends ILoginRepository {
  final IApiClient client;

  LoginRepository(this.client);

  @override
  Future<Either<Failure, LoginModel>> login({
    required String email,
    required String password,
    required String url,
  }) async {


    final body = {"email": email.toLowerCase(), "password": password};
    final response = await client.post(url: url, body: body);

    return response.fold(
          (ifLeft) {
        return Left(ifLeft);
      },
          (ifRight) {
        final LoginModel loginModel = LoginModel.fromJson(ifRight.data);
        return Right(loginModel);
      },
    );
  }
}
