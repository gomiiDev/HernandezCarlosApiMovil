import '../entities/user_entity.dart';
import '../../data/repositories/base_repository.dart';

class GetUsersPaginatedUseCase {
  final BaseRepository repo;

  GetUsersPaginatedUseCase(this.repo);

  Future<List<UserEntity>> call(int page, int limit) {
    return repo.getUsersPaginated(page, limit);
  }
}
