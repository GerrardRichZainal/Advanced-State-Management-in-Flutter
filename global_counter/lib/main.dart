import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'global_state.dart';
import 'counter_list_page.dart';

void main() {
  runApp(
    // Provider untuk global state
    ChangeNotifierProvider(
      create: (_) => GlobalState(),
      child: const MyApp(),
    ),
  );
}

/// Entry point aplikasi Global Counter
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Global Counter App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: CounterListPage(), // halaman utama: list counter global
    );
  }
}
