import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lending_system/data/store/cart_store.dart';
import 'package:lending_system/presentation/widgets/layout_wrapper.dart';
import 'package:provider/provider.dart';

void main() {
  group('LayoutWrapper Tests', () {
    late CartStore cartStore;

    setUp(() {
      cartStore = CartStore();
    });



    test('should create widget instance successfully', () {
      final widget = LayoutWrapper(
        child: Container(),
      );
      
      expect(widget, isNotNull);
      expect(widget.child, isA<Container>());
    });

    test('should be a StatelessWidget', () {
      final widget = LayoutWrapper(
        child: Container(),
      );
      
      expect(widget, isA<StatelessWidget>());
    });

    test('should accept any widget as child', () {
      final testChild = Text('Test Widget');
      final widget = LayoutWrapper(
        child: testChild,
      );
      
      expect(widget.child, equals(testChild));
    });
  });
}