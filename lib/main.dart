import 'app.dart';
import 'app_export.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  initDependencies();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<HomeCubit>(
          create: (_) => HomeCubit(repository: HomeRepository(sl<IApiClient>()), localService: sl<ILocalService>()),
        ),
      ],
      child: const MyApp(),
    ),
  );
}
