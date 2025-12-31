import 'package:flutter/material.dart';
import '../../core/services/firestore_service.dart';

class BranchSelectPage extends StatelessWidget {
  const BranchSelectPage({super.key});

  static const String restaurantId = 'ickJ0BIvEs7QJaHZTdyE';

  @override
  Widget build(BuildContext context) {
    final service = FirestoreService();

    return Scaffold(
      appBar: AppBar(title: const Text('Chọn chi nhánh')),
      body: FutureBuilder(
        future: service.getBranches(restaurantId),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data!.docs;

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final branch = docs[index];
              return ListTile(
                title: Text(branch['name']),
                subtitle: Text(branch['address']),
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    '/menu',
                    arguments: {
                      'restaurantId': restaurantId,
                      'branchId': branch.id,
                    },
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
