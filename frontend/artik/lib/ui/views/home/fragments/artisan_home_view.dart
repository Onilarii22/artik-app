import 'package:artik/app/app.bottomsheets.dart';
import 'package:artik/app/app.locator.dart';
import 'package:artik/ui/common/app_colors.dart';
import 'package:artik/ui/views/home/home_viewmodel.dart';
import 'package:flutter/material.dart';

import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

class ArtisanHomeView extends StackedView<HomeViewModel> {
  const ArtisanHomeView({Key? key}) : super(key: key);

  @override
  void onViewModelReady(HomeViewModel viewModel) {
    viewModel.initServices(); // Charger la liste au montage
    super.onViewModelReady(viewModel);
  }

  @override
  Widget builder(BuildContext context, HomeViewModel viewModel, Widget? child) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Bonjour ${viewModel.user} 👋',
            style: const TextStyle(
              color: blue,
              fontSize: 24,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 16),
          const AppointmentComponent(
            appointmentDetails: "Aujourd’hui avec Aminata à 14h",
          ),
          const SizedBox(height: 16),
          const Text(
            "Statistiques",
            style: TextStyle(
              color: textColor,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: StatisticsComponent(
                  title: "Avis",
                  description: "4.8",
                  isReview: true,
                ),
              ),
              SizedBox(width: 4),
              Expanded(
                child: StatisticsComponent(
                  title: "Revenu mensuel",
                  description: "50 000 FCFA",
                ),
              ),
              SizedBox(width: 4),
              Expanded(
                child: StatisticsComponent(
                  title: "Rdv par mois",
                  description: "24",
                ),
              ),
            ],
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
          const SizedBox(height: 12),
          if (viewModel.isLoadingServices)
            const Center(child: CircularProgressIndicator())
          else if (viewModel.services.isEmpty)
            const Center(
              child: Text(
                "Aucun service trouvé. Veuillez en créer un.",
                style: TextStyle(color: textColor, fontSize: 14),
              ),
            )
          else
            Column(
              children: viewModel.services
                  .map(
                    (s) => Padding(
                      padding: const EdgeInsets.only(
                          bottom: 12.0),
                      child: ArtisanService(
                        serviceName: s.name,
                        price: s.price.toString(),
                        onDelete: () => viewModel.deleteService(s.id),
                      ),
                    ),
                  )
                  .toList(),
            ),
          const SizedBox(height: 8),
          Center(
            child: GestureDetector(
              onTap: () async {
                final response =
                    await locator<BottomSheetService>().showCustomSheet(
                  variant: BottomSheetType.addService,
                  isScrollControlled: true
                );

                if (response?.confirmed == true) {
                  await viewModel.initServices();
                }
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 8.0,
                  horizontal: 16,
                ),
                decoration: BoxDecoration(
                  color: blue,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  "Ajouter",
                  style: TextStyle(
                    color: white,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  @override
  HomeViewModel viewModelBuilder(BuildContext context) => HomeViewModel();
}

class AppointmentComponent extends StatelessWidget {
  const AppointmentComponent({super.key, required this.appointmentDetails});

  final String appointmentDetails;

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
              const Text(
                "Prochain rendez-vous",
                style: TextStyle(
                  color: textColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                appointmentDetails,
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
              "Voir détails",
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

class StatisticsComponent extends StatelessWidget {
  const StatisticsComponent({
    super.key,
    required this.title,
    required this.description,
    this.isReview = false,
  });

  final String title;
  final String description;
  final bool isReview;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      padding: const EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        color: white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: orange),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: textColor,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
            textAlign: TextAlign.center,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                description,
                style: const TextStyle(
                  color: textColor,
                  fontSize: 14,
                ),
              ),
              if (isReview)
                const Icon(
                  Icons.star,
                  color: yellow,
                  size: 16,
                )
            ],
          ),
        ],
      ),
    );
  }
}

class ArtisanService extends StatelessWidget {
  const ArtisanService({
    super.key,
    required this.serviceName,
    required this.price,
    required this.onDelete,
  });

  final String serviceName;
  final String price;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              serviceName,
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
        GestureDetector(
          onTap: onDelete,
          child: const Icon(Icons.delete, color: orange),
        ),
      ],
    );
  }
}
