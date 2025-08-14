import 'package:artik/app/app.bottomsheets.dart';
import 'package:artik/app/app.dialogs.dart';
import 'package:artik/app/app.locator.dart';
import 'package:artik/app/app.router.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:stacked_services/stacked_services.dart';
import 'package:toastification/toastification.dart';

import 'core/local/setup_hive.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupHive();
  await setupLocator();
  setupDialogUi();
  setupBottomSheetUi();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ToastificationWrapper(
      config: ToastificationConfig(
        alignment: Alignment.bottomCenter,
        marginBuilder: (context, alignment) =>
            const EdgeInsetsGeometry.symmetric(horizontal: 16, vertical: 16),
      ),
      child: MaterialApp(
        initialRoute: Routes.onboardingView,
        onGenerateRoute: StackedRouter().onGenerateRoute,
        navigatorKey: StackedService.navigatorKey,
        navigatorObservers: [StackedService.routeObserver],
        theme: ThemeData(
          textTheme: GoogleFonts.ralewayTextTheme(),
        ),
      ),
    );
  }
}
