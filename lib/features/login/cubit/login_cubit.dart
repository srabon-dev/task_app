import 'package:appifylab/app_export.dart';
part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final ILoginRepository repository;
  final ILocalService localService;

  LoginCubit({required this.repository, required this.localService,}) : super(LoginInitial());

  Future<void> login({required String email, required String password}) async {
    try{
      emit(LoginLoading());
      final response = await repository.login(email: email, password: password, url: ApiUrls.login());

      response.fold((ifLeft){
        emit(LoginError(ifLeft.message));
      }, (ifRight){
        if(ifRight.token != null && ifRight.token!.isNotEmpty){
          localService.saveToken(token: ifRight.token!).then((isSave){
            if(isSave){
              emit(LoginCompleted(LoginEntities(ifRight.token!)));
            }else {
              emit(LoginError("Please Again Login"));
            }
          });
        }else {
          emit(LoginError("Please Again Login"));
        }
      });
    }catch(e){
      emit(LoginError(e.toString()));
    }
  }
}
