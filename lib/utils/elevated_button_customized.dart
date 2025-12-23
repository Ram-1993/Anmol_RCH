import 'package:flutter/material.dart';

/// Created By Nawab Singh Koli
class ElevatedButtonCustomized extends StatelessWidget {
  final double width;
  final double height;
  final String label;

  const ElevatedButtonCustomized({
    super.key,
    this.width = 150,
    this.height = 40,
    required this.label
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        onPressed: () {},
        child: Text(label)
      ),
    );
  }
}
