import 'package:artik/app/app.locator.dart';
import 'package:artik/app/app.router.dart';
import 'package:artik/ui/common/app_colors.dart';
import 'package:artik/ui/views/artisan_sign_up/artisan_sign_up_view.form.dart';
import 'package:artik/ui/widgets/common/custom_app_bar.dart';
import 'package:artik/ui/widgets/common/custom_button.dart';
import 'package:artik/ui/widgets/common/custom_input.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import 'package:stacked_shared/stacked_shared.dart';

import 'artisan_sign_up_viewmodel.dart';

@FormView(
  fields: [
    FormTextField(name: "lastname"),
    FormTextField(name: "firstname"),
    FormTextField(name: "email"), 
    FormTextField(name: "phone"),
    FormTextField(name: "category"),
    FormTextField(name: "location"),
    FormTextField(name: "description"),
    FormTextField(name: "npi"),
    FormTextField(name: "rccm"),
  ],
)
class ArtisanSignUpView extends StackedView<ArtisanSignUpViewModel>
    with $ArtisanSignUpView {
  const ArtisanSignUpView({Key? key}) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    ArtisanSignUpViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      backgroundColor: white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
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
                  controller: emailController,
                  label: 'Email',
                ),
                const SizedBox(height: 16),
                CustomInput(
                  controller: phoneController,
                  label: 'Téléphone',
                ),
                const SizedBox(height: 16),
                CustomInput(
                  controller: categoryController,
                  label: 'Catégorie',
                ),
                const SizedBox(height: 16),
                CustomInput(
                  controller: locationController,
                  label: 'Localisation',
                ),
                const SizedBox(height: 16),
                CustomInput(
                  controller: descriptionController,
                  label: 'Description',
                ),
                const SizedBox(height: 16),
                CustomInput(
                  controller: npiController,
                  label: 'NPI',
                  textInputType: TextInputType.number,
                ),
                const SizedBox(height: 16),
                CustomInput(
                  controller: rccmController,
                  label: 'RCCM',
                  textInputType: TextInputType.number,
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
            ),
          ),
        ),
      ),
    );
  }

  @override
  void onViewModelReady(ArtisanSignUpViewModel viewModel) {
    syncFormWithViewModel(viewModel);
  }

  @override
  ArtisanSignUpViewModel viewModelBuilder(
    BuildContext context,
  ) =>
      ArtisanSignUpViewModel();
}
