import 'package:flutter/material.dart';
import 'package:m_gold/content.dart';

class Red extends StatelessWidget {
  const Red({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text('RED GOLD', style: TextStyle(color: Colors.blue)),
        ),
        backgroundColor: Colors.black,
      ),
      body: Category(),
    );
  }
}
