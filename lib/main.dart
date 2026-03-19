import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'task_dashboard.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  try {
    await Supabase.initialize(
      url: 'https://awdobgfvqnpmzvilznxm.supabase.co',
      anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImF3ZG9iZ2Z2cW5wbXp2aWx6bnhtIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzM4Njk3NzYsImV4cCI6MjA4OTQ0NTc3Nn0.dzGY5ISC8K3OHm2FDXgesETSsH-GU8LkGH7t-hFfTdo',
    );
  } catch (e) {
    debugPrint("Could not initialize Supabase. This might happen if already initialized: $e");
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Task App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Inter',
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2ECC94)),
        useMaterial3: true,
      ),
      home: const TaskDashboardScreen(userName: 'Usuario'),
    );
  }
}
