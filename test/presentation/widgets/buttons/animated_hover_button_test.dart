import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lending_system/presentation/widgets/buttons/animated_hover_button.dart';

void main() {
  group('ShadButtonWithAnimation Tests', () {
    testWidgets('should create ShadButtonWithAnimation widget without errors', (WidgetTester tester) async {
      // Test that ShadButtonWithAnimation can be instantiated without throwing errors
      bool buttonPressed = false;
      
      final button = ShadButtonWithAnimation(
        onPressed: () {
          buttonPressed = true;
        },
        child: const Text('Test Button'),
      );
      
      expect(button, isA<ShadButtonWithAnimation>());
      expect(button.onPressed, isNotNull);
      expect(button.child, isA<Text>());
    });

    testWidgets('should render ShadButtonWithAnimation correctly', (WidgetTester tester) async {
      bool buttonPressed = false;
      
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ShadButtonWithAnimation(
              onPressed: () {
                buttonPressed = true;
              },
              child: const Text('Test Button'),
            ),
          ),
        ),
      );

      // Verify the widget is rendered
      expect(find.byType(ShadButtonWithAnimation), findsOneWidget);
      expect(find.text('Test Button'), findsOneWidget);
      expect(buttonPressed, isFalse);
    });

    testWidgets('should handle button press', (WidgetTester tester) async {
      bool buttonPressed = false;
      
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ShadButtonWithAnimation(
              onPressed: () {
                buttonPressed = true;
              },
              child: const Text('Test Button'),
            ),
          ),
        ),
      );

      // Tap the button
      await tester.tap(find.byType(ShadButtonWithAnimation));
      await tester.pump();

      // Verify the callback was called
      expect(buttonPressed, isTrue);
    });

    testWidgets('should apply custom properties correctly', (WidgetTester tester) async {
      const customBackgroundColor = Colors.red;
      const customHoverColor = Colors.green;
      const customBorderRadius = BorderRadius.all(Radius.circular(16));
      const customPadding = EdgeInsets.all(20);
      const customDuration = Duration(milliseconds: 500);
      
      final button = ShadButtonWithAnimation(
        onPressed: () {},
        backgroundColor: customBackgroundColor,
        hoverColor: customHoverColor,
        borderRadius: customBorderRadius,
        padding: customPadding,
        duration: customDuration,
        child: const Text('Custom Button'),
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: button,
          ),
        ),
      );

      // Verify custom properties are applied
      expect(button.backgroundColor, equals(customBackgroundColor));
      expect(button.hoverColor, equals(customHoverColor));
      expect(button.borderRadius, equals(customBorderRadius));
      expect(button.padding, equals(customPadding));
      expect(button.duration, equals(customDuration));
    });

    testWidgets('should use default values when not specified', (WidgetTester tester) async {
      final button = ShadButtonWithAnimation(
        onPressed: () {},
        child: const Text('Default Button'),
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: button,
          ),
        ),
      );

      // Verify default values
      expect(button.backgroundColor, equals(Colors.blue));
      expect(button.hoverColor, equals(const Color(0x33FFFFFF)));
      expect(button.borderRadius, equals(const BorderRadius.all(Radius.circular(8))));
      expect(button.duration, equals(const Duration(milliseconds: 300)));
      expect(button.padding, isNull);
    });



    test('should create widget instance successfully', () {
      // Test basic widget creation
      final button = ShadButtonWithAnimation(
        onPressed: () {},
        child: const Text('Instance Test'),
      );
      
      expect(button, isNotNull);
      expect(button, isA<StatefulWidget>());
      expect(button.runtimeType, equals(ShadButtonWithAnimation));
    });
  });
}