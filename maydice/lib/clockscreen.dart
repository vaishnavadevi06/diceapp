import 'package:flutter/material.dart';

class Clockscreen extends StatefulWidget {
  const Clockscreen({super.key});

  @override
  State<Clockscreen> createState() => _ClockscreenState();
}

class _ClockscreenState extends State<Clockscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: Colors.pink);
  }
}
