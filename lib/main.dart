import 'package:flutter/material.dart';
import 'package:learnprovier/lesson1/counter_provider.dart';
import 'package:learnprovier/lesson2/presentation/product/producs_page.dart';
import 'package:learnprovier/lesson2/view_model/products_viewmodel.dart';
import 'package:learnprovier/lesson3/ui/write_db_page.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CounterProvider()),
        ChangeNotifierProvider(create: (_) => ProductsViewModel()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: WriteDbPage(),
    );
  }
}
