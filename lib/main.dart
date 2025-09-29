import 'package:flutter/material.dart';
import 'form_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // ✅ remove debug banner
      title: 'Mon Formulaire',
      theme: ThemeData(
        primarySwatch: Colors.teal, // ✅ match your form style
      ),
      home: const FormPage(), // ✅ Start directly with your form
    );
  }
}
