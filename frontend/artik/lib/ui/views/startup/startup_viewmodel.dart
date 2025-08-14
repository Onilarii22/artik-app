import 'package:artik/core/api/local/local_client.dart';
import 'package:artik/core/data/models/user/user.dart';
import 'package:stacked/stacked.dart';
import 'package:artik/app/app.locator.dart';
import 'package:artik/app/app.router.dart';
import 'package:stacked_services/stacked_services.dart';
import 'package:velocity_x/velocity_x.dart';

class StartupViewModel extends ReactiveViewModel {
  final _navigationService = locator<NavigationService>();

  Future runStartupLogic() async {
    final localClient = locator<LocalClient>().localService();

    User? user = await localClient.getCurrentUser();

    await Future.delayed(3.seconds);

    if (user != null) {
      _navigationService.replaceWithHomeView();
      return;
    }

    _navigationService.replaceWithOnboardingView();
  }
}
