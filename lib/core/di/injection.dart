import 'package:get_it/get_it.dart';
import '../../app_export.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {

  sl.registerLazySingleton<Dio>(() => Dio(BaseOptions(
    connectTimeout: const Duration(seconds: 30),
    receiveTimeout: const Duration(seconds: 30),
  )));

  sl.registerLazySingleton<IApiClient>(() => ApiClient(
    dio: sl<Dio>(),
  ));

  sl.registerLazySingleton<ILocalService>(() => LocalService());
}
