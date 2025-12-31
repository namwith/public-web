import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app.dart';
import 'core/firebase/firebase_init.dart';
import 'state/order_state.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await FirebaseInit.init();

  runApp(
    ChangeNotifierProvider(
      create: (_) => OrderState(),
      child: const MyApp(),
    ),
  );
}
