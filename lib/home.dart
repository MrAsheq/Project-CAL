import 'package:flutter/material.dart';
import 'package:project_cal/project_cal.dart';
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Project: CAL",
      home: ProjectCal(),
    );
  }
}
