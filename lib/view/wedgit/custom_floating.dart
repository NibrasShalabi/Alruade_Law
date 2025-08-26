import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class CustomFloatingActionButton extends StatelessWidget {
  final IconData icon;
  final String url;

  const CustomFloatingActionButton({
    super.key,
    required this.icon,
    required this.url,
  });

  void _launchSocial() async {
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    }
  }

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: _launchSocial,
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: Icon(icon, color: Colors.blue[800], size: 40),
    );
  }
}
