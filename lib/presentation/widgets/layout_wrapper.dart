import 'package:flutter/material.dart';
import 'package:lending_system/data/store/cart_store.dart';
import 'package:lending_system/presentation/widgets/cart_drawer.dart';
import 'package:provider/provider.dart';
import 'navbar.dart';

class LayoutWrapper extends StatelessWidget {
  final Widget child;

  const LayoutWrapper({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<CartStore>(
        builder: (context, cartStore, _) {
          return Stack(
            children: [
              Column(
                children: [
                  const CustomNavbar(),
                  Expanded(child: child),
                ],
              ),
              // Cart Drawer
              if (cartStore.isCartOpen)
                CartDrawer(
                  isOpen: cartStore.isCartOpen,
                  onClose: () => cartStore.closeCart(),
                ),
            ],
          );
        },
      ),
    );
  }
}
