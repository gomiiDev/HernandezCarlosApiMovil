import '../../domain/entities/user_entity.dart';
import '../../domain/usecases/get_paginated_users_usecase.dart';
import '../../domain/usecases/get_users_by_company_usecase.dart';
import 'base_viewmodel.dart';

class UserViewModel extends BaseViewModel {
  final GetUsersPaginatedUseCase getUsersPaginatedUseCase;
  final GetUsersByCompanyFilterUseCase getUsersByCompanyFilterUseCase;

  UserViewModel(
      this.getUsersPaginatedUseCase,
      this.getUsersByCompanyFilterUseCase,
      );

  List<UserEntity> users = [];
  int page = 1;
  final int limit = 5;

  Future<void> loadPage(int pageNumber) async {
    setLoading(true);
    page = pageNumber;
    users = await getUsersPaginatedUseCase(page, limit);
    setLoading(false);
  }

  Future<void> filterUsers(String companyName) async {
    setLoading(true);
    users = await getUsersByCompanyFilterUseCase(companyName);
    setLoading(false);
  }
}

