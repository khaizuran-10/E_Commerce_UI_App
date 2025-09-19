import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'pages/login_page.dart';
import 'pages/home_page.dart';
import 'pages/product_detail_page.dart';
import 'pages/account_page.dart';
import 'pages/change_password_page.dart';
import 'pages/edit_profile_page.dart';
import 'pages/cart_page.dart';
import 'providers/app_provider.dart';
import 'models/product.dart';
import 'models/cart_item.dart';
import 'pages/chat_page.dart';
import 'pages/list_chat_page.dart';
import 'pages/detail_chat_page.dart';
import 'services/cart_service.dart'; // ⬅️ penting buat register provider

void main() {
  // Buat instance CartService yang akan dibagikan
  final cartService = CartService();
  
  runApp(
    MultiProvider(
      providers: [
        // Gunakan instance CartService yang sama untuk AppProvider dan provider terpisah
        ChangeNotifierProvider<AppProvider>(
          create: (_) => AppProvider(cartService: cartService),
        ),
        // Provider terpisah untuk CartService
        ChangeNotifierProvider<CartService>(
          create: (_) => cartService,
        ),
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
      title: 'E-Commerce App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        primaryColor: const Color(0xFF6366F1),
        colorScheme: ColorScheme.fromSwatch().copyWith(
          primary: const Color(0xFF6366F1),
          secondary: const Color(0xFF8B5CF6),
        ),
        fontFamily: 'SF Pro Display',
        visualDensity: VisualDensity.adaptivePlatformDensity,
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
        appBarTheme: const AppBarTheme(
          elevation: 0,
          centerTitle: true,
          backgroundColor: Colors.transparent,
          iconTheme: IconThemeData(color: Colors.white),
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.symmetric(vertical: 16, horizontal: 24),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(12)),
            ),
            elevation: 0,
            backgroundColor: Color(0xFF6366F1),
            foregroundColor: Colors.white,
            textStyle: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(12)),
            borderSide: BorderSide.none,
          ),
          hintStyle: TextStyle(color: Colors.grey),
          labelStyle: TextStyle(color: Colors.black87),
        ),
      ),
      home: const LoginPage(),
      routes: {
        '/login': (context) => const LoginPage(),
        '/home': (context) => const HomePage(),
        '/product': (context) {
          final product = ModalRoute.of(context)!.settings.arguments as Product?;
          // Guard against null when opening /product directly on web (no arguments available)
          if (product == null) {
            return const HomePage();
          }
          return ProductDetailPage(product: product);
        },
        // Some parts of the app referenced '/product/detail'. Map it safely too.
        '/product/detail': (context) {
          final product = ModalRoute.of(context)!.settings.arguments as Product?;
          if (product == null) {
            return const HomePage();
          }
          return ProductDetailPage(product: product);
        },
        '/cart': (context) => const CartPage(),
        '/account': (context) => const AccountPage(),
        '/edit-profile': (context) => const EditProfilePage(),
        '/change-password': (context) => const ChangePasswordPage(),
        '/chat': (context) => const ChatPage(),
        '/list-chat': (context) => const ChatListPage(),
        '/chat-detail': (context) => const ChatScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == 'HomePage') {
          return MaterialPageRoute(builder: (_) => const HomePage());
        }
        return null;
      },
    );
  }
}
