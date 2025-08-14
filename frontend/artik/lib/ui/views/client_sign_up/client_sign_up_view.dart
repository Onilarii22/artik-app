import 'package:artik/app/app.locator.dart';
import 'package:artik/app/app.router.dart';
import 'package:artik/ui/common/app_colors.dart';
import 'package:artik/ui/widgets/common/custom_app_bar.dart';
import 'package:artik/ui/widgets/common/custom_button.dart';
import 'package:artik/ui/widgets/common/custom_input.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import 'package:stacked_shared/stacked_shared.dart';
import 'package:velocity_x/velocity_x.dart';

import 'client_sign_up_view.form.dart';
import 'client_sign_up_viewmodel.dart';

@FormView(
  fields: [
    FormTextField(name: "lastname"),
    FormTextField(name: "firstname"),
    FormTextField(name: "email"),
    FormTextField(name: "phone"),
  ],
)
class ClientSignUpView extends StackedView<ClientSignUpViewModel>
    with $ClientSignUpView {
  const ClientSignUpView({Key? key}) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    ClientSignUpViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      backgroundColor: white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            //spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CustomAppBar(),
              const SizedBox(height: 32),
              const Text(
                'Inscription',
                style: TextStyle(
                  color: blue,
                  fontSize: 30,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Text(
                'Veuillez créer un compte',
                style: TextStyle(
                  color: textColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 32),
              CustomInput(
                controller: lastnameController,
                label: 'Nom',
              ),
              const SizedBox(height: 16),
              CustomInput(
                controller: firstnameController,
                label: 'Prénom(s)',
              ),
              const SizedBox(height: 16),
              CustomInput(
                controller: phoneController,
                textInputType: TextInputType.phone,
                label: 'Téléphone',
                hasPrefix: true,
              ),
              const SizedBox(height: 16),
              CustomInput(
                controller: emailController,
                label: 'Email',
              ),
              const SizedBox(height: 16),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 20,
                    height: 20,
                    child: Checkbox(
                      value: viewModel.acceptTerms,
                      onChanged: viewModel.setAcceptTerms,
                      activeColor: orange,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                      side: const BorderSide(
                        color: orange,
                        width: 1.5,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text(
                      "J'accepte les conditions d'utilisation et la politique de confidentialité",
                      style: TextStyle(
                        color: textColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              CustomButton(
                title: "Continuer",
                isLoading: viewModel.isBusy,
                isEnabled: viewModel.acceptTerms,
                onPressed: viewModel.submit,
              ),
              const SizedBox(height: 16),
              Center(
                child: Column(
                  children: [
                    const Text(
                      "Vous avez déjà un compte ?",
                      style: TextStyle(
                        color: textColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        locator<NavigationService>().navigateToLoginView();
                      },
                      child: const Text(
                        "Se connecter",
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
              )
            ],
          ).scrollVertical(),
        ),
      ),
    );
  }

  @override
  void onViewModelReady(ClientSignUpViewModel viewModel) {
    syncFormWithViewModel(viewModel);
  }

  @override
  ClientSignUpViewModel viewModelBuilder(BuildContext context) =>
      ClientSignUpViewModel();
}
