import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mvvmapp/src/app/mvvm_app.dart';

void main() {
  testWidgets('loads tasks and toggles completion', (tester) async {
    await tester.pumpWidget(const MvvmApp());

    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await tester.pumpAndSettle();

    expect(find.text('MVVM Tasks'), findsOneWidget);
    expect(find.text('Готово 1 из 3'), findsOneWidget);
    expect(find.text('Подключить Elementary'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('task-2')));
    await tester.pumpAndSettle();

    expect(find.text('Готово 2 из 3'), findsOneWidget);
  });
}
