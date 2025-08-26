import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/constants/colors.dart';
import '../../core/constants/text_styles.dart';
import '../home/controller/home_controller.dart';
import 'custom_form_field.dart';

class ReportForm extends StatelessWidget {
  final HomeController controller = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        vertical: AppSizes.responsiveHeight(context, 0.03),
      ),
      padding: EdgeInsets.all(AppSizes.responsiveWidth(context, 0.05)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 5,
            blurRadius: 7,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Form(
        key: controller.reportFormKey, // تم نقل المفتاح هنا
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'formtitle'.tr,
              style: AppTextStyles.formTitle(context),
            ),
            SizedBox(height: AppSizes.responsiveHeight(context, 0.02)),
            _buildFormField(
              context: context,
              label: 'formpersonal'.tr,
              icon: Icons.person,
              controller: controller.fullNameController,
              isRequired: true,
            ),
            _buildFormField(
              context: context,
              label: 'formcantry'.tr,
              icon: Icons.flag,
              controller: controller.countryController,
              isRequired: true,
            ),
            _buildFormField(
              context: context,
              label: 'formpassport'.tr,
              icon: Icons.credit_card,
              controller: controller.passportNumberController,
              isRequired: true,
            ),
            _buildFormField(
              context: context,
              label: 'formphone'.tr,
              icon: Icons.phone,
              controller: controller.phoneController,
              keyboardType: TextInputType.phone,
              validator: (value) {
                if (value!.isEmpty) return 'مطلوب';
                if (!RegExp(r'^[0-9]+$').hasMatch(value)) return 'formerror1'.tr;
                return null;
              },
            ),
            _buildFormField(
              context: context,
              label: 'formcompany'.tr,
              icon: Icons.business,
              controller: controller.companyNameController,
              isRequired: true,
            ),
            _buildFormField(
              context: context,
              label: 'formamount'.tr,
              icon: Icons.attach_money,
              controller: controller.amountController,
              keyboardType: TextInputType.number,
              validator: (value) {
                if (value!.isEmpty) return 'مطلوب';
                if (double.tryParse(value) == null) return 'formerror2ً'.tr;
                return null;
              },
            ),
            _buildFormField(
              context: context,
              label: 'formyear'.tr, // تأكد أن لديك ترجمة لهذا المفتاح
              icon: Icons.calendar_today,
              controller: controller.yearController,
              keyboardType: TextInputType.number,
              validator: (value) {
                if (value!.isEmpty) return 'مطلوب';
                final year = int.tryParse(value);
                if (year == null || year < 1900 || year > DateTime.now().year) {
                  return 'الرجاء إدخال سنة صحيحة';
                }
                return null;
              },
            ),

            _buildDropdownField(
              context: context,
              label: 'formqweschen'.tr,
              icon: Icons.help_outline,
              items: ['formresoult1'.tr, 'formresoult2'.tr],
              onChanged: controller.updateRecoveryChoice,
            ),
            Obx(() => controller.recoveryChoice.value
                ? _buildFormField(
              context: context,
              label: 'formdescription'.tr,
              icon: Icons.description,
              controller: controller.messageController,
              maxLines: 4,
            )
                : const SizedBox.shrink()),
            SizedBox(height: AppSizes.responsiveHeight(context, 0.03)),
            Obx(() => ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: controller.isLoading.value
                    ? Colors.grey
                    : AppColor.Kpraymarycolor,
                padding: EdgeInsets.symmetric(
                  horizontal: AppSizes.responsiveWidth(context, 0.1),
                  vertical: AppSizes.responsiveHeight(context, 0.02),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: controller.isLoading.value ? null : controller.submitForm,
              child: controller.isLoading.value
                  ? const CircularProgressIndicator(color: Colors.white)
                  : Text(
                'formbuton'.tr,
                style: AppTextStyles.buttonText(context),
              ),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildFormField({
    required BuildContext context,
    required String label,
    required IconData icon,
    required TextEditingController controller,
    bool isRequired = false,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
    int maxLines = 1,
  }) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: AppSizes.responsiveWidth(context, 0.4),
      ),
      child: CustomFormField(
        label: label,
        icon: icon,
        isRequired: isRequired,
        keyboardType: keyboardType,
        maxLines: maxLines,
        textEditingController: controller,
        validator: validator,
      ),
    );
  }

  Widget _buildDropdownField({
    required BuildContext context,
    required String label,
    required IconData icon,
    required List<String> items,
    required Function(String?) onChanged,
  }) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: AppSizes.responsiveWidth(context, 0.4),
      ),
      child: CustomFormField(
        label: label,
        icon: icon,
        dropdownItems: items,
        onChanged: onChanged,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'مطلوب';
          }
          return null;
        },
        selectedValue: items.contains(controller.isRecover.value)
            ? controller.isRecover.value
            : null, // Ensure selected value is part of items list
      ),
    );
  }



}
