abstract class ILocalService{
  Future<String?> getToken();
  Future<bool> saveToken({required String token});
}