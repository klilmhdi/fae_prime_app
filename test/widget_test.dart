import 'package:fae_prime_app/app.dart';
import 'package:fae_prime_app/features/authentication/view_model/repo/auth_repo.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(App(AuthRepository()));
  });
}
