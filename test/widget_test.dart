import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_project_1/main.dart';

void main() {
  testWidgets('Splash page shows loading content', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump();

    expect(find.text('欢迎回来'), findsOneWidget);
    expect(find.text('正在加载应用...'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await tester.pumpAndSettle(const Duration(seconds: 2));
  });

  testWidgets('Splash transitions to login page', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.pumpAndSettle(const Duration(seconds: 2));

    expect(find.text('用户名'), findsOneWidget);
    expect(find.text('密码'), findsOneWidget);
    expect(find.text('登录'), findsOneWidget);
  });

  testWidgets('Login validates empty fields', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle(const Duration(seconds: 2));

    await tester.tap(find.text('登录'));
    await tester.pumpAndSettle();

    expect(find.text('请输入用户名'), findsWidgets);
    expect(find.text('请输入密码'), findsWidgets);
  });
}
