import 'package:flutter/material.dart';
import 'package:lending_system/data/store/cart_store.dart';
import 'package:lending_system/presentation/pages/home_page.dart';
import 'package:lending_system/presentation/pages/products_page.dart';
import 'package:lending_system/presentation/themes/app_colors.dart';
import 'package:provider/provider.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<CartStore>(
      create: (context) => CartStore(),
      child: ShadApp(
        title: 'MarketMingle',
        theme: lendingSystemTheme,
        routes: {'/products': (context) => const ProductsPage()},
        onGenerateRoute: (settings) {
          if (settings.name == '/products') {
            final args = settings.arguments as Map<String, String>?;
            return MaterialPageRoute(
              builder: (context) => ProductsPage(
                initialSearch: args?['search'],
                initialCategory: args?['category'],
                initialSort: args?['sort'],
              ),
            );
          }
          return null;
        },
        home: const HomePage(),
      ),
    );
  }
}
