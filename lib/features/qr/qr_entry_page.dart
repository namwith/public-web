import 'package:flutter/material.dart';
import 'dart:html' as html;

class QrEntryPage extends StatelessWidget {
  const QrEntryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final uri = Uri.parse(html.window.location.href);
    final params = uri.queryParameters;

    // Dùng mã QR thật
    // final restaurantId = params['restaurantId'];
    // final branchId = params['branchId'];
    // final tableId = params['tableId']; // nullable

    // Tạm dùng để hardcode mã QR
    final restaurantId = 'ickJ0BIvEs7QJaHZTdyE';
    final branchId = 't1GJgJlLQXebFyGIBtF8';
    final tableId = 'J6EywjDPvd1sALe12WaA'; // nullable

    if (restaurantId == null || branchId == null) {
      return const Scaffold(
        body: Center(
          child: Text('QR không hợp lệ'),
        ),
      );
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Navigator.pushReplacementNamed(
        context,
        '/menu',
        arguments: {
          'restaurantId': restaurantId,
          'branchId': branchId,
          'tableId': tableId, // có thì dine-in
        },
      );
    });

    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }
}
