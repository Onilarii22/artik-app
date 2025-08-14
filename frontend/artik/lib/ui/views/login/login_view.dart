import 'package:artik/app/app.locator.dart';
import 'package:artik/app/app.router.dart';
import 'package:artik/ui/common/app_colors.dart';
import 'package:artik/ui/widgets/common/custom_app_bar.dart';
import 'package:artik/ui/widgets/common/custom_button.dart';
import 'package:artik/ui/widgets/common/custom_input.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' hide Form;
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import 'package:stacked_shared/stacked_shared.dart';
import 'package:velocity_x/velocity_x.dart';

import 'login_view.form.dart';
import 'login_viewmodel.dart';

@FormView(
  fields: [
    FormTextField(name: "email"),
    FormTextField(name: "password"),
  ],
)
class LoginView extends StackedView<LoginViewModel> with $LoginView {
  const LoginView({Key? key}) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    LoginViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      backgroundColor: white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CustomAppBar(),
              const SizedBox(height: 32),
              const Text(
                'Connexion',
                style: TextStyle(
                  color: blue,
                  fontSize: 30,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Text(
                'Veuillez vous connecter à votre compte',
                style: TextStyle(
                  color: textColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 32),
              CustomInput(
                controller: emailController,
                label: 'Email',
              ),
              const SizedBox(height: 16),
              CustomInput(
                controller: passwordController,
                label: 'Mot de passe',
                isPassword: true,
              ),
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () {
                      locator<NavigationService>()
                          .navigateToForgetPasswordView();
                    },
                    child: const Text(
                      "Mot de passe oublié ?",
                      style: TextStyle(
                        color: orange,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        decoration: TextDecoration.underline,
                        decorationColor: orange,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              CustomButton(
                title: "Se connecter",
                onPressed: viewModel.submit,
                isLoading: viewModel.isBusy,
              ),
              const SizedBox(height: 32),
              const Text(
                "Vous n’avez pas de compte ?",
                style: TextStyle(
                  color: textColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ).centered(),
              TextButton(
                onPressed: () {
                  locator<NavigationService>().navigateToRoleSelectionView();
                },
                child: const Text(
                  "S'inscrire",
                  style: TextStyle(
                    color: orange,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    decoration: TextDecoration.underline,
                    decorationColor: orange,
                  ),
                ),
              ).centered(),
            ],
          ).scrollVertical(),
        ),
      ),
    );
  }

  @override
  void onViewModelReady(LoginViewModel viewModel) {
    syncFormWithViewModel(viewModel);

    if (kDebugMode) {
      emailController.text = "";
      passwordController.text = "";
    }
  }

  @override
  LoginViewModel viewModelBuilder(BuildContext context) => LoginViewModel();
}
