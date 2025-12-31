import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/services/firestore_service.dart';
import '../../state/order_state.dart';

class PhoneLoginPage extends StatefulWidget {
  const PhoneLoginPage({super.key});

  @override
  State<PhoneLoginPage> createState() => _PhoneLoginPageState();
}

class _PhoneLoginPageState extends State<PhoneLoginPage> {
  final controller = TextEditingController();
  bool error = false;

  @override
  Widget build(BuildContext context) {
    final order = context.read<OrderState>();
    final service = FirestoreService();

    return Scaffold(
      appBar: AppBar(title: const Text('Nhập số điện thoại')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: controller,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: 'Số điện thoại',
                errorText: error ? 'Không tìm thấy khách hàng' : null,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              child: const Text('Tiếp tục'),
              onPressed: () async {
                final snap =
                await service.findCustomerByPhone(controller.text.trim());

                if (snap.docs.isEmpty) {
                  setState(() => error = true);
                  return;
                }

                order.setCustomer(snap.docs.first.id);
                Navigator.pushReplacementNamed(context, '/cart');
              },
            )
          ],
        ),
      ),
    );
  }
}
