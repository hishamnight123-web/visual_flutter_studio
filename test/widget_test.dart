import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:visual_flutter_studio/main.dart';

void main() {
  testWidgets('App launches successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const VisualFlutterStudioApp());
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
