import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';
import 'models/product.dart';
import 'providers/auth_provider.dart';
import 'providers/cart_provider.dart';
import 'providers/main_tab_provider.dart';
import 'providers/order_provider.dart';
import 'providers/product_provider.dart';
import 'providers/user_profile_provider.dart';
import 'screens/cart_screen.dart';
import 'screens/checkout_screen.dart';
import 'screens/login_registration_screen.dart';
import 'screens/main_shell.dart';
import 'screens/order_history_screen.dart';
import 'screens/product_detail_screen.dart';
import 'screens/product_listing_screen.dart';
import 'services/auth_service.dart';
import 'services/firestore_service.dart';
import 'theme/app_theme.dart';
import 'utils/app_routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    debugPrint('Firebase init error: $e');
  }

  final authService = AuthService();
  final firestoreService = FirestoreService();

  runApp(
    MultiProvider(
      providers: [
        Provider.value(value: authService),
        Provider.value(value: firestoreService),
        ChangeNotifierProvider(create: (_) => AuthProvider(authService)),
        ChangeNotifierProvider(create: (_) => MainTabProvider()),
        ChangeNotifierProvider(
          create: (_) => ProductProvider(firestoreService)..fetchProducts(),
        ),
        ChangeNotifierProvider(create: (_) => OrderProvider(firestoreService)),
        ChangeNotifierProxyProvider<AuthProvider, CartProvider>(
          create: (_) => CartProvider(firestoreService),
          update: (_, auth, cart) {
            cart!.updateUserId(auth.user);
            return cart;
          },
        ),
        ChangeNotifierProxyProvider<AuthProvider, UserProfileProvider>(
          create: (_) => UserProfileProvider(firestoreService, ''),
          update: (_, auth, previous) {
            if (auth.user != null && previous != null) {
              previous.updateUserId(auth.user!.uid);
              return previous;
            }
            return previous ??
                UserProfileProvider(firestoreService, auth.user?.uid ?? '');
          },
        ),
      ],
      child: const NocturnalBoutiqueApp(),
    ),
  );
}

/// Root [MaterialApp]: dark theme, named routes, auth-gated home shell.
class NocturnalBoutiqueApp extends StatelessWidget {
  const NocturnalBoutiqueApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'The Nocturnal Boutique',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark(),
      home: const _AuthGate(),
      routes: {
        AppRoutes.productListing: (_) => const ProductListingScreen(),
        AppRoutes.checkout: (_) => const CheckoutScreen(),
        AppRoutes.orderHistory: (_) => const OrderHistoryScreen(),
        // Cart as a pushed route (optional deep link) reuses same screen widget.
        '/cart': (_) => const CartScreen(embeddedInShell: false),
      },
      onGenerateRoute: (settings) {
        if (settings.name == AppRoutes.productDetail) {
          final product = settings.arguments as Product?;
          return PageRouteBuilder<void>(
            pageBuilder: (_, _, _) => ProductDetailScreen(product: product),
            transitionsBuilder: (_, animation, _, child) {
              return FadeTransition(opacity: animation, child: child);
            },
          );
        }
        return null;
      },
    );
  }
}

class _AuthGate extends StatelessWidget {
  const _AuthGate();

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, auth, _) {
        if (auth.isLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        return auth.signedIn
            ? const MainShell()
            : const LoginRegistrationScreen();
      },
    );
  }
}
