import 'package:flutter/material.dart';

class Heading extends StatelessWidget {
  final String title;
  const Heading({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Text(title, style: Theme.of(context).textTheme.displaySmall),
      margin: EdgeInsets.symmetric(
        vertical: 16.0,
      ),
    );
  }
}
