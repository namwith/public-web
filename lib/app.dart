import 'package:flutter/material.dart';
import 'features/branch_select/branch_select_page.dart';
import 'features/menu/menu_page.dart';
import 'features/cart/cart_page.dart';
import 'features/login/phone_login_page.dart';
import 'features/qr/qr_entry_page.dart';
import 'features/success/success_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Restaurant Public Web',
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (_) => const BranchSelectPage(),
        '/menu': (_) => const MenuPage(),
        '/cart': (_) => const CartPage(),
        '/login': (_) => const PhoneLoginPage(),
        '/qr': (_) => const QrEntryPage(),
        '/success': (_) => const SuccessPage(),
      },
    );
  }
}
