import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/services/api_service.dart';
import '../../../models/data/data_models.dart';

class HomeController extends GetxController {
  final ApiService _apiService = Get.find();

  final fullNameController = TextEditingController();
  final countryController = TextEditingController();
  final phoneController = TextEditingController();
  final passportNumberController = TextEditingController();
  final companyNameController = TextEditingController();
  final amountController = TextEditingController();
  final yearController = TextEditingController();
  final messageController = TextEditingController();

  final recoveryChoice = false.obs;
  final selectedButton = ''.obs;
  final hoveredButton = ''.obs;
  final isLoading = false.obs;
  final errorMessage = ''.obs;

  final GlobalKey contactKey = GlobalKey();
  final GlobalKey reportFormKey = GlobalKey();
  final ScrollController scrollController = ScrollController();

  final isRecover = 'formresoult2'.tr.obs;

  void updateRecoveryChoice(String? value) {
    isRecover.value = value ?? 'formresoult2'.tr;
    recoveryChoice.value = value == 'formresoult1'.tr;
  }

  Future<void> submitForm() async {
    try {
      isLoading(true);
      errorMessage('');

      if (_validateFields()) {
        final request = EmailRequest(
          fullName: fullNameController.text,
          country: countryController.text,
          phone: phoneController.text,
          passportNumber: passportNumberController.text,
          companyName: companyNameController.text,
          amount: double.tryParse(amountController.text) ?? 0.0,
          year: int.tryParse(yearController.text) ?? 0,
          isRecover: isRecover.value,
          message: messageController.text,
        );

        final response = await _apiService.sendEmail(request.toJson());

        if (response.statusCode == 200) {
          Get.snackbar(
            'successfully'.tr,
            'successfullysup'.tr,
            backgroundColor: Colors.green,
            colorText: Colors.white,
          );
          resetForm();
        } else {
          Get.snackbar(
            'errortitle'.tr,
            'errorsuptitle3'.tr,
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
        }
      }
    } catch (e) {
      errorMessage(e.toString());
      Get.snackbar(
        'errortitle'.tr,
        e.toString(),
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading(false);
    }
  }

  bool _validateFields() {
    if (fullNameController.text.isEmpty ||
        countryController.text.isEmpty ||
        phoneController.text.isEmpty ||
        passportNumberController.text.isEmpty ||
        companyNameController.text.isEmpty ||
        amountController.text.isEmpty ||
        yearController.text.isEmpty) {
      errorMessage('errorsuptitle1'.tr);
      Get.snackbar(
        'errortitle'.tr,
        'errorsuptitle1'.tr,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    }
    final yearValue = int.tryParse(yearController.text) ?? 0;
    if (yearValue < 1900 || yearValue > DateTime.now().year) {
      errorMessage('errorsuptitle2'.tr);
      Get.snackbar(
        'errortitle'.tr,
        'errorsuptitle1'.tr,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    }
    return true;
  }

  void resetForm() {
    fullNameController.clear();
    countryController.clear();
    phoneController.clear();
    passportNumberController.clear();
    companyNameController.clear();
    amountController.clear();
    yearController.clear();
    messageController.clear();
    isRecover.value = 'لا';
    recoveryChoice.value = false;
  }

  void scrollToContact() {
    if (contactKey.currentContext != null) {
      Scrollable.ensureVisible(
        contactKey.currentContext!,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOut,
      );
    }
  }

  void scrollToForm() {
    final context = reportFormKey.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  void selectButton(String buttonType) {
    selectedButton.value = buttonType;
  }

  void setHovered(String buttonType) {
    hoveredButton.value = buttonType;
  }

  @override
  void onClose() {
    fullNameController.dispose();
    countryController.dispose();
    phoneController.dispose();
    passportNumberController.dispose();
    companyNameController.dispose();
    amountController.dispose();
    yearController.dispose();
    messageController.dispose();
    scrollController.dispose();
    super.onClose();
  }
}