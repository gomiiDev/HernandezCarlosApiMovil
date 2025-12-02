import '../../domain/entities/user_entity.dart';

abstract class BaseRepository{
  Future<List<UserEntity>> getUsers();
  Future<List<UserEntity>> getUsersPaginated(int page, int limit);
  Future<List<UserEntity>> getUsersByCompanyFilter(String companyName);
}