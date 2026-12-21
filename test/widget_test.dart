import 'package:flutter_test/flutter_test.dart';
import 'package:path_mobile/main.dart';
import 'package:path_mobile/ui/auth/auth_screen.dart';

void main() {
  testWidgets('PATH opens the welcome screen when signed out', (tester) async {
    await tester.pumpWidget(const PathApp());
    await tester.pumpAndSettle();

    expect(find.byType(AuthScreen), findsOneWidget);
    expect(find.text('Masuk'), findsOneWidget);
    expect(find.text('Daftar'), findsOneWidget);
  });
}
