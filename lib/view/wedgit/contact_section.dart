import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/constants/text_styles.dart';
import '../home/controller/home_controller.dart';

class ContactSection extends StatelessWidget {
  final HomeController controller = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return Container(
      key: controller.contactKey,
      padding: EdgeInsets.symmetric(
        vertical: AppSizes.responsiveHeight(context, 0.05),
      ),
      decoration: const BoxDecoration(color: Colors.white),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildSocialIcon(FontAwesomeIcons.whatsapp, Colors.green),
              _buildSocialIcon(Icons.facebook, Colors.blue[900]!),
              _buildSocialIcon(Icons.camera_alt, Colors.pink),
            ],
          ),
          SizedBox(height: AppSizes.responsiveHeight(context, 0.02)),
          Column(
            children: [
              Text(
                'location'.tr,
                style: AppTextStyles.bodyMedium(context),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSocialIcon(IconData icon, Color color) {
    return IconButton(
      icon: Icon(icon, size: AppSizes.iconSizeMedium),
      color: color,
      onPressed: () => launchSocial(icon),
    );
  }

  void launchSocial(IconData icon) async {
    String url = '';
    if (icon == Icons.telegram) url = 'https://t.me/yourchannel';
    if (icon == FontAwesomeIcons.whatsapp) url = 'https://wa.me/yournumber';
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    }
  }
}