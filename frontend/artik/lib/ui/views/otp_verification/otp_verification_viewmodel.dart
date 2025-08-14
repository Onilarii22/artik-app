import 'package:artik/app/app.router.dart';
import 'package:artik/services/toast_service.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

import '../../../app/app.locator.dart';
import '../../../core/data/repositories/auth_repository.dart';

class OtpVerificationViewModel extends BaseViewModel {
  final String token;

  final _authRepository = AuthRepository();
  final _toastService = locator<ToastService>();
  final _navigationService = locator<NavigationService>();

  OtpVerificationViewModel({required this.token});

  String _otp = "";
  bool get isValid => _otp.length == 5;

  setOtp(String otp) {
    _otp = otp;
    notifyListeners();
  }

  void submit() {
    if (isBusy || !isValid) {
      return;
    }
    _handleFormSubmission();
  }

  Future _handleFormSubmission() async {
    final response =
        await runBusyFuture(_authRepository.verifyOtp(token, _otp));

    response.fold((failure) {
      _toastService.showErrorToast(failure.message);
    }, (passwordToken) async {
      _navigationService.replaceWithCreatePasswordView(token: passwordToken);
    });
  }
}
