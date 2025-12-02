import '../entities/user_entity.dart';
import '../../data/repositories/base_repository.dart';

class GetUsersByCompanyFilterUseCase {
  final BaseRepository repo;

  GetUsersByCompanyFilterUseCase(this.repo);

  Future<List<UserEntity>> call(String companyName) {
    return repo.getUsersByCompanyFilter(companyName);
  }
}
