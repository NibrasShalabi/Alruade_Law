import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:get/get.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/constants/text_styles.dart';
import '../../models/service_model.dart';
import 'service_card.dart';

class ServicesSection extends StatelessWidget {
   ServicesSection({super.key});

  final List<ServiceModel> services =  [
    ServiceModel(
      title: 'cardtitle1'.tr,
      icon: Icons.track_changes,
      description: 'cardsuptitle1'.tr,
    ),
    ServiceModel(
      title: 'cardtitle2'.tr,
      icon: Icons.group,
      description: 'cardsuptitle2'.tr,
    ),
    ServiceModel(
      title: 'cardtitle3'.tr,
      icon: Icons.shield,
      description: 'cardsuptitle3'.tr,
    ),
    ServiceModel(
      title: 'cardtitle4'.tr,
      icon: Icons.support_agent,
      description: 'cardsuptitle4'.tr,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 15,
            spreadRadius: 5,
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: AppSizes.responsiveHeight(context, 0.03),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'cardtitle'.tr,
              style: AppTextStyles.sectionTitle(context),
            ),
            SizedBox(height: AppSizes.responsiveHeight(context, 0.03)),
            CarouselSlider(
              options: CarouselOptions(
                height: AppSizes.responsiveHeight(context, 0.5),
                viewportFraction: 0.4,
                enlargeCenterPage: true,
                autoPlay: true,
                autoPlayInterval: const Duration(seconds: 3),
              ),
              items: services.map((service) {
                return Builder(
                  builder: (BuildContext context) {
                    return Container(
                      width: AppSizes.responsiveWidth(context, 0.4),
                      margin: const EdgeInsets.symmetric(horizontal: 5.0),
                      child: ServiceCard(service),
                    );
                  },
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
