import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:app_8bits/app/core/widgets/pixel_background.dart';

void main() {
  testWidgets('pixel background renders its child', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: PixelBackground(
          child: Scaffold(
            backgroundColor: Colors.transparent,
            body: Center(child: Text('8bits')),
          ),
        ),
      ),
    );

    expect(find.text('8bits'), findsOneWidget);
  });
}
