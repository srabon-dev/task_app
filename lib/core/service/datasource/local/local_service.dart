import 'package:appifylab/app_export.dart';

class LocalService extends ILocalService{
  @override
  Future<String?> getToken() async{
    try{
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString(LocalKeys.token);
    } catch(_) {
      return null;
    }
  }

  @override
  Future<bool> saveToken({required String token}) async {
    try{
      final prefs = await SharedPreferences.getInstance();
      return prefs.setString(LocalKeys.token, token);
    } catch(_) {
      return false;
    }
  }
}