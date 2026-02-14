import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:maydice/dashboardscreen.dart';
import 'package:maydice/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(MyWidget());
}

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Dashboardscreen());
  }
}
