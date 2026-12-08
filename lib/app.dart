import 'package:flutter/material.dart';
import 'package:number_generator/pages/number_generator.dart';

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NumberGame(),
    );
  }
}