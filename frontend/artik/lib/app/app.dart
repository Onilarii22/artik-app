import 'package:artik/ui/bottom_sheets/notice/notice_sheet.dart';
import 'package:artik/ui/dialogs/info_alert/info_alert_dialog.dart';
import 'package:artik/ui/views/home/home_view.dart';
import 'package:artik/ui/views/startup/startup_view.dart';
import 'package:stacked/stacked_annotations.dart';
import 'package:stacked_services/stacked_services.dart';
import 'package:artik/ui/views/onboarding/onboarding_view.dart';
import 'package:artik/ui/views/landing/landing_view.dart';
import 'package:artik/ui/views/client_sign_up/client_sign_up_view.dart';
import 'package:artik/ui/views/artisan_sign_up/artisan_sign_up_view.dart';
import 'package:artik/ui/views/login/login_view.dart';
import 'package:artik/ui/views/create_password/create_password_view.dart';
import 'package:artik/ui/views/role_selection/role_selection_view.dart';
import 'package:artik/ui/views/otp_verification/otp_verification_view.dart';
import 'package:artik/ui/views/forget_password/forget_password_view.dart';
import 'package:artik/ui/views/artisan_details/artisan_details_view.dart';
import 'package:artik/services/toast_service.dart';

import '../core/api/local/local_client.dart';
import '../core/api/remote/api_client.dart';
import 'package:artik/services/user_service.dart';
import 'package:artik/services/category_service.dart';
import 'package:artik/ui/bottom_sheets/add_service/add_service_sheet.dart';
import 'package:artik/ui/views/category/category_view.dart';
// @stacked-import

@StackedApp(
  logger: StackedLogger(),
  routes: [
    MaterialRoute(page: HomeView),
    MaterialRoute(page: StartupView),
    MaterialRoute(page: OnboardingView),
    MaterialRoute(page: LandingView),

    MaterialRoute(page: ClientSignUpView),
    MaterialRoute(page: ArtisanSignUpView),
    MaterialRoute(page: LoginView),
    MaterialRoute(page: CreatePasswordView),
    MaterialRoute(page: RoleSelectionView),
    MaterialRoute(page: OtpVerificationView),
    MaterialRoute(page: ForgetPasswordView),
    MaterialRoute(page: ArtisanDetailsView),
    MaterialRoute(page: CategoryView),
// @stacked-route
  ],
  dependencies: [
    LazySingleton(classType: BottomSheetService),
    LazySingleton(classType: DialogService),
    LazySingleton(classType: NavigationService),
    LazySingleton(classType: ToastService),
    LazySingleton(classType: ApiClient),
    LazySingleton(classType: LocalClient),
    InitializableSingleton(classType: UserService),
    InitializableSingleton(classType: CategoryService),
// @stacked-service
  ],
  bottomsheets: [
    StackedBottomsheet(classType: NoticeSheet),
    StackedBottomsheet(classType: AddServiceSheet),
// @stacked-bottom-sheet
  ],
  dialogs: [
    StackedDialog(classType: InfoAlertDialog),
    // @stacked-dialog
  ],
)
class App {}
