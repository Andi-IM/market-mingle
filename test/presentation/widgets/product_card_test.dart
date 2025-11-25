import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lending_system/data/models/product.dart';
import 'package:lending_system/data/store/cart_store.dart';
import 'package:lending_system/presentation/widgets/product_card.dart';
import 'package:provider/provider.dart';

void main() {
  group('ProductCard Tests', () {
    late CartStore cartStore;
    late Product testProduct;

    setUp(() {
      cartStore = CartStore();
      testProduct = Product(
        id: '1',
        name: 'Test Product',
        description: 'Test Description',
        price: 99.99,
        imageUrl: 'https://example.com/image.jpg',
        category: 'Test Category',
        inStock: true,
        featured: false,
        rating: 4.5,
      );
    });



    test('should create widget instance successfully', () {
      final widget = ProductCard(
        product: testProduct,
        index: 0,
      );
      
      expect(widget, isNotNull);
      expect(widget.product, equals(testProduct));
      expect(widget.index, equals(0));
    });

    test('should be a StatelessWidget', () {
      final widget = ProductCard(
        product: testProduct,
        index: 0,
      );
      
      expect(widget, isA<StatelessWidget>());
    });

    test('should handle different product properties', () {
      final outOfStockProduct = Product(
        id: '3',
        name: 'Out of Stock Product',
        description: 'Out of Stock Description',
        price: 199.99,
        imageUrl: 'https://example.com/outofstock.jpg',
        category: 'Test Category',
        inStock: false,
        featured: false,
        rating: 3.0,
      );

      final widget = ProductCard(
        product: outOfStockProduct,
        index: 1,
      );
      
      expect(widget.product.inStock, isFalse);
      expect(widget.product.name, equals('Out of Stock Product'));
      expect(widget.index, equals(1));
    });
  });
}