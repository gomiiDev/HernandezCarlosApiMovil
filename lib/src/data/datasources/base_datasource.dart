import '../models/user_model.dart';

abstract class BaseDataSource{
  Future<List<UserModel>> fetchUsers();
  Future<List<UserModel>> fetchUsersPaginated(int page, int limit);
  Future<List<UserModel>> fetchUsersFiltered(String companyName);
}