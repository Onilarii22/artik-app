import 'dart:math';

import 'package:artik/ui/common/app_colors.dart';
import 'package:artik/ui/views/home/home_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

class SettingsView extends StackedView<HomeViewModel> {
  const SettingsView({Key? key}) : super(key: key);

  @override
  Widget builder(BuildContext context, HomeViewModel viewModel, Widget? child) {
    return Scaffold(
      backgroundColor: white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Mon profil',
            style: TextStyle(
              color: blue,
              fontSize: 24,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 16),
          Center(
            child: Column(
              children: [
                Image.network(
                  "https://avatar.iran.liara.run/public/${Random().nextInt(32)}",
                  height: 100,
                  width: 100,
                  fit: BoxFit.cover,
                ),
                const SizedBox(height: 8),
                Text(
                  viewModel.userFullName,
                  style: const TextStyle(
                    color: textColor,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  viewModel.email,
                  style: const TextStyle(
                    color: grey,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            "Paramètres",
            style: TextStyle(
              color: textColor,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          SettingsComponent(
            icon: Icons.edit,
            title: "Informations personnelles",
            onTap: () {},
          ),
          SettingsComponent(
            icon: Icons.logout,
            title: "Se déconnecter",
            onTap: () async {
              await viewModel.logout();
            },
          ),
        ],
      ),
    );
  }

  @override
  HomeViewModel viewModelBuilder(BuildContext context) => HomeViewModel();
}

class SettingsComponent extends StatelessWidget {
  const SettingsComponent({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      minVerticalPadding: 0,
      contentPadding: EdgeInsets.zero,
      leading: Container(
        padding: const EdgeInsets.all(8.0),
        decoration: BoxDecoration(
          color: orange,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          color: white,
          size: 18,
        ),
      ),
      title: Text(
        title,
        style: const TextStyle(
          color: textColor,
          fontSize: 14,
        ),
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        color: grey,
      ),
    );
  }
}
