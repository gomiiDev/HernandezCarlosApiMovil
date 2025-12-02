import '../datasources/base_datasource.dart';
import 'base_repository.dart';
import '../../domain/entities/user_entity.dart';

class UserRepositoryImp implements BaseRepository {
  final BaseDataSource ds;
  UserRepositoryImp(this.ds);

  @override
  Future<List<UserEntity>> getUsers() async {
    return await ds.fetchUsers();
  }

  @override
  Future<List<UserEntity>> getUsersPaginated(int page, int limit) async {
    return await ds.fetchUsersPaginated(page, limit);
  }

  @override
  Future<List<UserEntity>> getUsersByCompanyFilter(String companyName) async {
    return await ds.fetchUsersFiltered(companyName);
  }
}