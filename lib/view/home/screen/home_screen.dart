import 'package:alruade_law/view/wedgit/custom_language_icon.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../wedgit/contact_section.dart';
import '../../wedgit/custom_app_bar.dart';
import '../../wedgit/custom_floating.dart';
import '../../wedgit/form_section.dart';
import '../../wedgit/header_section.dart';
import '../../wedgit/services_section.dart';
import '../controller/home_controller.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: CustomAppBar(
      title: 'appbartitle'.tr,
      buttonLabels: ['request'.tr
        , 'Contact'.tr],
      buttonTypes: ['consultation', 'contact'],
      controller: controller,
      trailing: CustomLanguageButton(),
    ),

    body: SingleChildScrollView(
        controller: controller.scrollController,
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            HeaderSection(),
            ServicesSection(),
            ReportForm(),
            ContactSection(),
          ],
        ),
      ),
      floatingActionButton: const CustomFloatingActionButton(
        icon: Icons.telegram,
        url: 'https://t.me/yourchannel',
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}
