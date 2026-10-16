import 'package:flutter/material.dart';

class M5FlexibleRow extends StatelessWidget {
  const M5FlexibleRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Flexible(
          child: Container(
            color: Colors.red,
            height: 100,
          ),
        ),
        Flexible(
          child: Container(
            color: Colors.green,
            height: 100,
          ),
        ),
        Flexible(
          child: Container(
            color: Colors.blue,
            height: 100,
          ),
        ),
      ],
    );
  }
}