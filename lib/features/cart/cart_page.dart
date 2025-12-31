import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../state/order_state.dart';
import '../../core/services/firestore_service.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final order = context.watch<OrderState>();
    final service = FirestoreService();

    return Scaffold(
      appBar: AppBar(title: const Text('Xác nhận đơn')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: order.items.length,
              itemBuilder: (context, index) {
                final item = order.items[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    title: Text(item.name),
                    subtitle: item.note.isNotEmpty ? Text('Ghi chú: ${item.note}') : null,
                    leading: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.remove),
                          onPressed: () {
                            if (item.quantity > 1) {
                              order.updateQuantity(item.menuItemId, item.quantity - 1);
                            }
                          },
                        ),
                        Text('${item.quantity}'),
                        IconButton(
                          icon: const Icon(Icons.add),
                          onPressed: () {
                            order.updateQuantity(item.menuItemId, item.quantity + 1);
                          },
                        ),
                      ],
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.note),
                          onPressed: () async {
                            final noteController = TextEditingController(text: item.note);
                            final result = await showDialog<String>(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: const Text('Thêm ghi chú'),
                                content: TextField(
                                  controller: noteController,
                                  decoration: const InputDecoration(
                                    hintText: 'Nhập ghi chú...',
                                  ),
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: const Text('Hủy'),
                                  ),
                                  TextButton(
                                    onPressed: () => Navigator.pop(context, noteController.text),
                                    child: const Text('Lưu'),
                                  ),
                                ],
                              ),
                            );
                            if (result != null) {
                              order.updateNote(item.menuItemId, result);
                            }
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () {
                            order.removeItem(item.menuItemId);
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: ElevatedButton(
              child: const Text('Xác nhận đặt món'),
              onPressed: () async {
                if (order.isOnline && order.customerId == null) {
                  Navigator.pushNamed(context, '/login');
                  return;
                }

                final sessionRef = await service.createSession(
                  restaurantId: order.restaurantId!,
                  branchId: order.branchId!,
                  data: {
                    'tableId': order.tableId,
                    'type': order.isDineIn ? 'dine_in' : 'delivery',
                    'status': 'open',
                    'createdAt': FieldValue.serverTimestamp(),
                    'createdBy': 'guest',
                    'customerId': order.customerId,
                    'totalAmount': order.totalAmount,
                  },
                );

                for (final item in order.items) {
                  await service.addSessionItem(
                    restaurantId: order.restaurantId!,
                    branchId: order.branchId!,
                    sessionId: sessionRef.id,
                    data: {
                      'menuItemId': item.menuItemId,
                      'nameSnapshot': item.name,
                      'priceSnapshot': item.price,
                      'quantity': item.quantity,
                      'note': item.note,
                      'status': 'pending',
                    },
                  );
                }

                order.clear();
                Navigator.pushReplacementNamed(context, '/success');
              },
            ),
          )
        ],
      ),
    );
  }
}
