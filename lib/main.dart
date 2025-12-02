import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'src/data/datasources/user_api_datasource.dart';
import 'src/data/repositories/user_repository_imp.dart';
import 'src/domain/usecases/get_paginated_users_usecase.dart';
import 'src/domain/usecases/get_users_by_company_usecase.dart';
import 'src/presentation/routes/app_routes.dart';
import 'src/presentation/viewmodels/user_viewmodel.dart';

void main() {
  final datasource = UserApiDatasource();
  final repo = UserRepositoryImp(datasource);
  final getUsersPaginatedUseCase = GetUsersPaginatedUseCase(repo);
  final getUsersByFilter = GetUsersByCompanyFilterUseCase(repo);
  runApp(MyApp(getUsersPaginatedUseCase: getUsersPaginatedUseCase, getUsersByCompanyFilterUseCase: getUsersByFilter));
}

class MyApp extends StatelessWidget {
  final GetUsersPaginatedUseCase getUsersPaginatedUseCase;
  final GetUsersByCompanyFilterUseCase getUsersByCompanyFilterUseCase;
  const MyApp({
    super.key,
    required this.getUsersPaginatedUseCase,
    required this.getUsersByCompanyFilterUseCase,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
            create: (_) => UserViewModel(getUsersPaginatedUseCase, getUsersByCompanyFilterUseCase)..loadPage(1)
        ),
      ],
      child: MaterialApp(
        title: "HernandezCarlos",
        routes: AppRoutes.routes,
      ),
    );
  }
}


