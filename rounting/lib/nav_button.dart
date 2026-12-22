import 'package:flutter/material.dart';

class NavButton extends StatelessWidget {
  final String label;
  final String routeName;
  final Object? arguments;

  const NavButton({
    super.key,
    required this.label,
    required this.routeName,
    this.arguments,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () =>
          Navigator.pushNamed(context, routeName, arguments: arguments),
      child: Text(label),
    );
  }
}
