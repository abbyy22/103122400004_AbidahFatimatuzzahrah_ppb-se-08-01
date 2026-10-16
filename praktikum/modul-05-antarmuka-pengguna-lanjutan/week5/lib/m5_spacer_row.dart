import 'package:flutter/material.dart';

class SpacerRow extends StatelessWidget {
  const SpacerRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          color: Colors.red,
          height: 100,
          width: 100,
        ),
        const Spacer(),
        Container(
          color: Colors.green,
          height: 100,
          width: 100,
        ),
        const Spacer(flex: 2),
        Container(
          color: Colors.blue,
          height: 100,
          width: 100,
        ),
      ]
    );
  }
}