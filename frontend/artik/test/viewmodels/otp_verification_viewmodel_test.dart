import 'package:flutter_test/flutter_test.dart';
import 'package:artik/app/app.locator.dart';

import '../helpers/test_helpers.dart';

void main() {
  group('OtpVerificationViewModel Tests -', () {
    setUp(() => registerServices());
    tearDown(() => locator.reset());
  });
}
