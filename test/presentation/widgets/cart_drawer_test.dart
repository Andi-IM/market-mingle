import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lending_system/data/models/product.dart';
import 'package:lending_system/data/store/cart_store.dart';
import 'package:lending_system/presentation/widgets/cart_drawer.dart';
import 'package:provider/provider.dart';

void main() {
  group('CartDrawer Tests', () {
    late CartStore cartStore;

    setUp(() {
      cartStore = CartStore();
    });



    test('should create widget instance successfully', () {
      final widget = CartDrawer(
        isOpen: true,
        onClose: () {},
      );
      
      expect(widget, isNotNull);
      expect(widget.isOpen, isTrue);
    });

    test('should handle default values correctly', () {
      bool closeCalled = false;
      final widget = CartDrawer(
        isOpen: false,
        onClose: () {
          closeCalled = true;
        },
      );
      
      expect(widget.isOpen, isFalse);
      widget.onClose();
      expect(closeCalled, isTrue);
    });
  });
}