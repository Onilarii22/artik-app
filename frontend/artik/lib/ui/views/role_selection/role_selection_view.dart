import 'package:artik/app/app.locator.dart';
import 'package:artik/app/app.router.dart';
import 'package:artik/ui/common/app_colors.dart';
import 'package:artik/ui/widgets/common/custom_app_bar.dart';
import 'package:artik/ui/widgets/common/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

import 'role_selection_viewmodel.dart';

class RoleSelectionView extends StackedView<RoleSelectionViewModel> {
  const RoleSelectionView({Key? key}) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    RoleSelectionViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
        backgroundColor: white,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                const CustomAppBar(),
                const SizedBox(height: 32),
                const Text(
                  'S’inscrire en tant qu’artisan ou client',
                  style: TextStyle(
                    color: textColor,
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),
                CustomButton(
                  title: 'Artisan',
                  onPressed: () {
                    locator<NavigationService>().navigateToArtisanSignUpView();
                  },
                ),
                const SizedBox(height: 16),
                CustomButton(
                  title: 'Client',
                  onPressed:
                      locator<NavigationService>().navigateToClientSignUpView,
                  buttonColor: orange,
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
                            fontWeight: FontWeight.w600,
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
        ));
  }

  @override
  RoleSelectionViewModel viewModelBuilder(
    BuildContext context,
  ) =>
      RoleSelectionViewModel();
}
