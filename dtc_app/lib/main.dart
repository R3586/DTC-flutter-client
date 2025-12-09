import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/api_service.dart';
import 'core/secure_storage.dart';
import 'providers/auth_provider.dart';
import 'providers/results_provider.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/register_screen.dart';
import 'screens/analysis_screen.dart';
import 'screens/history_screen.dart';
import 'screens/result_detail_screen.dart';

void main() {
  final storage = SecureStorage();
  final api = ApiService(storage);
  runApp(MyApp(api: api, storage: storage));
}

class MyApp extends StatelessWidget {
  final ApiService api;
  final SecureStorage storage;
  const MyApp({required this.api, required this.storage, super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) =>
              AuthProvider(api: api, storage: storage)..tryAutoLogin(),
        ),
        ChangeNotifierProvider(create: (_) => ResultsProvider(api: api)),
      ],
      child: MaterialApp(
        title: 'DTC App',
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: Color(0xFF7B4BFF),
            primary: Color(0xFF7B4BFF),
            secondary: Color(0xFF4A2EB0),
            tertiary: Color(0xFFEDE2FF),
          ),
          scaffoldBackgroundColor: Color(0xFFF6F2FF),
          appBarTheme: AppBarTheme(
            backgroundColor: Color(0xFF7B4BFF),
            foregroundColor: Colors.white,
            elevation: 0,
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ButtonStyle(
              backgroundColor: WidgetStateProperty.all(Color(0xFF7B4BFF)),
              foregroundColor: WidgetStateProperty.all(Colors.white),
              padding: WidgetStateProperty.all(
                EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              ),
              shape: WidgetStateProperty.all(
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ),
        ),
        initialRoute: '/',
        routes: {
          '/': (c) => Consumer<AuthProvider>(
            builder: (context, auth, _) {
              if (auth.isAuthenticated) return HomeScreen();
              return LoginScreen();
            },
          ),
          '/register': (_) => RegisterScreen(),
          '/home': (_) => HomeScreen(),
          '/analysis': (_) => AnalysisScreen(),
          '/history': (_) => HistoryScreen(),
        },
        onGenerateRoute: (settings) {
          if (settings.name == '/result') {
            final id = settings.arguments as String;
            return MaterialPageRoute(
              builder: (_) => ResultDetailScreen(resultId: id),
            );
          }
          return null;
        },
      ),
    );
  }
}
