import 'package:flutter/material.dart';
import 'pages/login_page.dart';
import 'pages/home_page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  await Supabase.initialize(
    url: 'https://bklcpwftruvbqgqjawcb.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImJrbGNwd2Z0cnV2YnFncWphd2NiIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTYwMjgyMTEsImV4cCI6MjA3MTYwNDIxMX0.WUyfKmrnbrJsDj2jeb4OTGtR-QCB2Kwru8VGiJJ2A_w',
  );

  runApp(const MyApp());
}
final  supabase = Supabase.instance.client;
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'IIT Bhilai Rideshare',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true, // optional
      ),
      home: const LoginPage(),
      routes: {
        '/login': (context) => const LoginPage(),
        '/home': (context) => const HomePage(),
      },
    );
  }
}
