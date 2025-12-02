import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/user_viewmodel.dart';
import '../../domain/entities/user_entity.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<UserViewModel>();

    // Para calcular cuántas páginas mostrar (jsonplaceholder devuelve 10)
    const int totalItems = 10;
    final int totalPages = (totalItems / vm.limit).ceil();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Usuarios"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                labelText: "Buscar por nombre de compañía",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (value) {
                if (value.isEmpty) {
                  vm.loadPage(1);
                } else {
                  vm.filterUsers(value);
                }
              },
            ),

            const SizedBox(height: 16),

            Expanded(
              child: vm.loading
                  ? const Center(child: CircularProgressIndicator())
                  : ListView.builder(
                itemCount: vm.users.length,
                itemBuilder: (context, index) {
                  final user = vm.users[index];
                  return _UserCard(user);
                },
              ),
            ),

            if (!vm.loading)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(totalPages, (index) {
                  final pageNumber = index + 1;
                  final isSelected = pageNumber == vm.page;

                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                        isSelected ? Colors.blue : Colors.grey[300],
                        foregroundColor:
                        isSelected ? Colors.white : Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: () {
                        vm.loadPage(pageNumber);
                      },
                      child: Text(pageNumber.toString()),
                    ),
                  );
                }),
              ),
          ],
        ),
      ),
    );
  }
}

class _UserCard extends StatelessWidget {
  final UserEntity user;
  const _UserCard(this.user);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(user.name,
                style: const TextStyle(
                    fontSize: 20, fontWeight: FontWeight.bold)),
            Text("@${user.username}",
                style: TextStyle(color: Colors.grey.shade600)),

            const SizedBox(height: 12),

            Row(children: [
              const Icon(Icons.email, size: 20),
              const SizedBox(width: 8),
              Expanded(child: Text(user.email)),
            ]),
            Row(children: [
              const Icon(Icons.phone, size: 20),
              const SizedBox(width: 8),
              Expanded(child: Text(user.phone)),
            ]),
            Row(children: [
              const Icon(Icons.language, size: 20),
              const SizedBox(width: 8),
              Expanded(child: Text(user.website)),
            ]),

            const SizedBox(height: 12),

            Row(children: [
              const Icon(Icons.business, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(user.companyName,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
              ),
            ]),
          ],
        ),
      ),
    );
  }
}
