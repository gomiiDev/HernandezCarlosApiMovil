import 'dart:convert';
import 'package:http/http.dart' as http;
import 'base_datasource.dart';
import '../models/user_model.dart';

class UserApiDatasource implements BaseDataSource {
  final String baseUrl = 'http://jsonplaceholder.typicode.com/users';

  @override
  Future<List<UserModel>> fetchUsers() async {
    final url = Uri.parse(baseUrl);
    final resp = await http.get(url);

    if (resp.statusCode != 200) {
      throw Exception('Error obteniendo usuarios');
    }

    final List data = jsonDecode(resp.body);
    return data.map((item) => UserModel.fromJson(item)).toList();
  }

  @override
  Future<List<UserModel>> fetchUsersPaginated(int page, int limit) async {
    final users = await fetchUsers();

    final start = (page - 1) * limit;
    final end = start + limit;

    if (start >= users.length) return [];

    return users.sublist(start, end > users.length ? users.length : end);
  }

  @override
  Future<List<UserModel>> fetchUsersFiltered(String companyName) async {
    final users = await fetchUsers();
    return users
        .where((u) =>
        u.companyName.toLowerCase().contains(companyName.toLowerCase()))
        .toList();
  }
}