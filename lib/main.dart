import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Import Providers
import 'providers/auth_provider.dart';
import 'providers/profile_provider.dart';

// Import Screens
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    // Memasang MultiProvider di puncak hirarki widget agar state dapat diakses global
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ProfileProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Portal Mahasiswa UTS',
      debugShowCheckedModeBanner: false,
      
      // Konfigurasi Tema Visual Premium & Konsisten (Aesthetic UI/UX)
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: const Color(0xFF5E35B1),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF5E35B1),
          primary: const Color(0xFF5E35B1),
          secondary: const Color(0xFF3F51B5),
          background: const Color(0xFFF5F7FA),
        ),
        fontFamily: 'Roboto', // Default modern font
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.white,
          foregroundColor: Color(0xFF311B92),
        ),
      ),

      // Konfigurasi Navigator menggunakan Named Routes (Kriteria Routing & Navigator)
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginScreen(),
        '/home': (context) => const HomeScreen(),
        '/profile': (context) => const ProfileScreen(),
      },
    );
  }
}
