import 'package:artik/ui/common/app_colors.dart';
import 'package:artik/ui/widgets/common/custom_app_bar.dart';
import 'package:artik/ui/widgets/common/custom_button.dart';
import 'package:artik/ui/widgets/common/custom_input.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import 'create_password_viewmodel.dart';

class CreatePasswordView extends StackedView<CreatePasswordViewModel> {
  final String token;

  const CreatePasswordView({Key? key, required this.token}) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    CreatePasswordViewModel viewModel,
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
                'Créer mot de passe',
                style: TextStyle(
                  color: blue,
                  fontSize: 30,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Text(
                'Veuillez créer un mot de passe',
                style: TextStyle(
                  color: textColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 32),
              CustomInput(
                controller: viewModel.confirmPasswordController,
                label: 'Mot de passe',
                isPassword: true,
              ),
              const SizedBox(height: 16),
              CustomInput(
                controller: viewModel.passwordController,
                label: 'Confimer le mot de passe',
                isPassword: true,
              ),
              const SizedBox(height: 32),
              CustomButton(
                title: "Créer",
                onPressed: viewModel.submit,
                isLoading: viewModel.isBusy,
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  CreatePasswordViewModel viewModelBuilder(BuildContext context) =>
      CreatePasswordViewModel(token: token);
}
