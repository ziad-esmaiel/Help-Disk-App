import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:help_disk_app/services/auth_services.dart';
import 'package:help_disk_app/authPages/login_page.dart';
import 'package:help_disk_app/authPages/register_page.dart';
import 'package:help_disk_app/userPages/user_page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'adminPages/admin_page.dart';

Future<void> main() async {

  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(url: 'https://loqdldonzopheahdbuvq.supabase.co',
      anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImxvcWRsZG9uem9waGVhaGRidXZxIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjA1MTg2OTUsImV4cCI6MjA3NjA5NDY5NX0.GwimTtADhX-aJ-XOtDnZlyWYplHzWcx036ut9nQgC-Q');
  runApp(const MyApp());
}

final cloud=Supabase.instance.client;

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginPage(),
    );
  }
}
