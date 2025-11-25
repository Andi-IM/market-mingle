import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lending_system/presentation/widgets/buttons/link_button.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  group('LinkButton Tests', () {
    testWidgets('should create LinkButton widget without errors', (WidgetTester tester) async {
      // Test that LinkButton can be instantiated without throwing errors
      bool buttonPressed = false;
      
      final button = LinkButton(
        text: 'Test Link',
        onPressed: () {
          buttonPressed = true;
        },
      );
      
      expect(button, isA<LinkButton>());
      expect(button.text, equals('Test Link'));
      expect(button.onPressed, isNotNull);
    });





    test('should create widget instance successfully', () {
      // Test basic widget creation
      final button = LinkButton(
        text: 'Instance Test',
        onPressed: () {},
      );
      
      expect(button, isNotNull);
      expect(button, isA<StatefulWidget>());
      expect(button.runtimeType, equals(LinkButton));
      expect(button.text, equals('Instance Test'));
    });

    test('should handle default values correctly', () {
      // Test widget with minimal required parameters
      final button = LinkButton(
        text: 'Minimal Link',
      );
      
      expect(button.text, equals('Minimal Link'));
      expect(button.onPressed, isNull);
      expect(button.textStyle, isNull);
      expect(button.noHover, isNull);
    });
  });
}