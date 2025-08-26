import 'package:flutter/material.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/constants/colors.dart';
import '../../core/constants/text_styles.dart';
import '../../models/service_model.dart';

class ServiceCard extends StatelessWidget {
  final ServiceModel service;

  const ServiceCard(this.service, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: AppSizes.itemMargin(context),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(service.icon,
              size: AppSizes.iconSize(context),
              color: AppColor.Kpraymarycolor),
          const SizedBox(height: 10),
          Text(service.title,
              style: AppTextStyles.cardTitle(context)),
          Padding(
            padding: AppSizes.textPadding(context),
            child: Text(
              service.description,
              style: AppTextStyles.cardBody(context),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}