// lib/main.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';

import 'application/state/app_state.dart';
import 'data/datasources/memory.dart';
import 'app/theme/theme.dart';

// Home & core pages
import 'presentation/home/home_page.dart';
import 'presentation/checkout/checkout_page.dart';
import 'presentation/notifications/notifications_page.dart';
import 'presentation/settings/settings_page.dart';
import 'presentation/orders/orders_page.dart'; // <-- thêm

// Detail page & entity cho onGenerateRoute
import 'domain/entities/entities.dart'; // <-- Book
import 'presentation/pages/detail/book_detail.dart'; // <-- trang chi tiết

// Auth
import 'presentation/auth/auth_gate.dart';
import 'presentation/auth/auth_state.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  final ds = MemoryDataSource();
  final appState = AppState(ds);
  final authState = AuthState();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => appState..loadPersisted()),
        ChangeNotifierProvider(create: (_) => authState..bindAuthStream()),
      ],
      child: const SportsBooksApp(),
    ),
  );
}

class SportsBooksApp extends StatelessWidget {
  const SportsBooksApp({super.key});

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();

    return MaterialApp(
      title: 'Sports Books',
      debugShowCheckedModeBanner: false,

      // Theme
      theme: buildAppTheme(),
      darkTheme: buildDarkTheme(),
      themeMode: app.themeMode,

      // Các route tĩnh
      routes: {
        '/checkout': (_) => const CheckoutPage(),
        '/notifications': (_) => const NotificationsPage(),
        '/settings': (_) => const SettingsPage(),
        '/orders': (_) => const OrdersPage(),
      },

      // Nhận Book làm arguments cho /book_detail
      onGenerateRoute: (settings) {
        if (settings.name == '/book_detail') {
          final book = settings.arguments as Book?;
          if (book != null) {
            return MaterialPageRoute(builder: (_) => BookDetail(book: book));
          }
        }
        return null; // để onUnknownRoute xử lý nếu không khớp
      },

      onUnknownRoute: (_) => MaterialPageRoute(
        builder: (_) => const Scaffold(
          body: Center(child: Text('Trang không tồn tại')),
        ),
      ),

      // Đăng nhập -> HomePage, chưa đăng nhập -> LoginPage (bên trong AuthGate)
      home: const AuthGate(signedIn: HomePage()),
    );
  }
}
