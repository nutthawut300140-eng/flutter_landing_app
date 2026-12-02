import 'package:flutter/material.dart';
import 'package:flutter_landing_app/views/home_ui.dart';

void main() {runApp(const FlutterLandingApp());}
class FlutterLandingApp extends StatefulWidget {
  const FlutterLandingApp({super.key});

  @override
  State<FlutterLandingApp> createState() => _FlutterLandingAppState();
}

class _FlutterLandingAppState extends State<FlutterLandingApp> {
  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
    debugShowCheckedModeBanner: false,
    home: const HomeUi()
    );
  }
}

