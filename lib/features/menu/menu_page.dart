import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/services/firestore_service.dart';
import '../../state/order_state.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  bool _initialized = false;
  late String restaurantId;
  late String branchId;
  String? tableId;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (_initialized) return;
    _initialized = true;

    final args =
    ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

    if (args == null) {
      final order = context.read<OrderState>();
      restaurantId = order.restaurantId!;
      branchId = order.branchId!;
      tableId = order.tableId;
      return;
    }

    restaurantId = args['restaurantId'];
    branchId = args['branchId'];
    tableId = args['tableId'];

    context.read<OrderState>().setContext(
      restaurantId: restaurantId,
      branchId: branchId,
      tableId: tableId,
    );
  }

  @override
  Widget build(BuildContext context) {
    final order = context.watch<OrderState>();
    final service = FirestoreService();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu'),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.pushNamed(context, '/cart');
            },
          )
        ],
      ),
      body: FutureBuilder(
        future: service.getMenuItems(restaurantId, branchId),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final items = snapshot.data!.docs;

          return ListView.builder(
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];

              return ListTile(
                title: Text(item['name']),
                subtitle: Text('${item['price']} ${item['currency']}'),
                trailing: ElevatedButton(
                  child: const Text('Thêm'),
                  onPressed: () {
                    order.addItem(
                      CartItem(
                        menuItemId: item.id,
                        name: item['name'],
                        price: item['price'],
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
