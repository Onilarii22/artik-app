import 'package:artik/gen/assets.gen.dart';
import 'package:artik/ui/common/app_colors.dart';
import 'package:artik/ui/widgets/common/custom_app_bar.dart';
import 'package:artik/ui/widgets/common/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import 'artisan_details_viewmodel.dart';

class ArtisanDetailsView extends StackedView<ArtisanDetailsViewModel> {
  const ArtisanDetailsView({Key? key}) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    ArtisanDetailsViewModel viewModel,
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
                const Row(
                  children: [
                    CustomAppBar(),
                    Spacer(),
                    Icon(Icons.favorite_border),
                    SizedBox(width: 12),
                    Icon(Icons.share),
                  ],
                ),
                const SizedBox(height: 32),
                Center(
                  child: Column(
                    children: [
                      Assets.img.profil.image(),
                      const SizedBox(height: 12),
                      const Text(
                        "Sophie Dubois",
                        style: TextStyle(
                          color: textColor,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const Text(
                        "Coiffeuse",
                        style: TextStyle(
                          color: textColor,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const Text(
                        "4.8 (125 avis) ·📍 Situé à : Tokpa, Cotonou",
                        style: TextStyle(
                          color: grey,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                const Text(
                  "Description",
                  style: TextStyle(
                    color: textColor,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi",
                  style: TextStyle(
                    color: grey,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  "Services proposés",
                  style: TextStyle(
                    color: textColor,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                const ServiceComponent(title: "Tresses", price: "25000"),
                const SizedBox(height: 12),
                const ServiceComponent(title: "Mèches", price: "25000"),
                /* const SizedBox(height: 16),
                const Text(
                  "Localisation",
                  style: TextStyle(
                    color: textColor,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Disponible à 1,4 km de votre position",
                  style: TextStyle(
                    color: grey,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 12),
                CustomButton(
                  title: 'Envoyer un message',
                  onPressed: () {},
                ),*/
                const SizedBox(height: 16),
                const Text(
                  "Avis",
                  style: TextStyle(
                    color: textColor,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                const ReviewComponent(),
                const SizedBox(height: 12),
                CustomButton(
                  title: 'Donner mon avis',
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  ArtisanDetailsViewModel viewModelBuilder(
    BuildContext context,
  ) =>
      ArtisanDetailsViewModel();
}

class ReviewComponent extends StatelessWidget {
  const ReviewComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Assets.img.profil.image(height: 40, width: 40),
        const SizedBox(width: 8),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  "Aisha Diallo",
                  style: TextStyle(
                    color: textColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(width: 12),
                Icon(Icons.star, color: yellow),
                Icon(Icons.star, color: yellow),
                Icon(Icons.star, color: yellow),
                Icon(Icons.star, color: yellow),
                Icon(Icons.star, color: yellow),
              ],
            ),
            Text(
              "Je recommande",
              style: TextStyle(
                color: textColor,
                fontSize: 14,
              ),
            ),
          ],
        )
      ],
    );
  }
}

class ServiceComponent extends StatelessWidget {
  const ServiceComponent({
    super.key,
    required this.title,
    required this.price,
  });

  final String title;
  final String price;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
          color: white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: const [
            BoxShadow(
              color: Color(0xFFF0F0F0),
              blurRadius: 6,
            ),
          ]),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: textColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                "$price FCFA",
                style: const TextStyle(
                  color: textColor,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.all(8.0),
            decoration: BoxDecoration(
              color: orange,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text(
              "Réserver",
              style: TextStyle(
                color: white,
                fontSize: 14,
              ),
            ),
          )
        ],
      ),
    );
  }
}
