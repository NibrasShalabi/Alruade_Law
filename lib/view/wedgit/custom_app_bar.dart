import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/constants/text_styles.dart';
import '../home/controller/home_controller.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<String> buttonLabels;
  final List<String> buttonTypes;
  final HomeController controller;
  final Widget? trailing;

  const CustomAppBar({
    required this.title,
    required this.buttonLabels,
    required this.buttonTypes,
    required this.controller,
    this.trailing,
    super.key,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return AppBar(
      title: Padding(
        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.03, vertical: 8),
        child: _buildAdaptiveTitle(context),
      ),
      actions: [
        Padding(
          padding: EdgeInsets.only(right: screenWidth * 0.03),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ..._buildActionButtons(),
              if (trailing != null) trailing!,
            ],
          ),
        ),
      ],
      flexibleSpace: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.white.withOpacity(0.1), Colors.transparent],
          ),
        ),
      ),
      leadingWidth: screenWidth * 0.1,
    );
  }

  Widget _buildAdaptiveTitle(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final textStyle = AppTextStyles.appBarText(context);
        final fontSize = _calculateFontSize(constraints.maxWidth, textStyle.fontSize ?? 20);
        return Text(
          title,
          style: textStyle.copyWith(fontSize: fontSize, height: 1.2),
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.visible,
        );
      },
    );
  }

  double _calculateFontSize(double availableWidth, double baseSize) {
    final textPainter = TextPainter(
      text: TextSpan(text: title, style: TextStyle(fontSize: baseSize)),
      maxLines: 1,
      textDirection: TextDirection.rtl,
    )..layout();

    if (textPainter.width > availableWidth) {
      return baseSize * 0.85;
    }
    return baseSize;
  }

  List<Widget> _buildActionButtons() {
    return List.generate(buttonLabels.length, (index) {
      return _buildAppBarButton(buttonLabels[index], buttonType: buttonTypes[index]);
    });
  }

  Widget _buildAppBarButton(String text, {required String buttonType}) {
    return Obx(() {
      final isSelected = controller.selectedButton.value == buttonType;
      final isHovered = controller.hoveredButton.value == buttonType;
      return MouseRegion(
        onEnter: (_) => controller.setHovered(buttonType),
        onExit: (_) => controller.setHovered(''),
        child: GestureDetector(
          onTap: () {
            controller.selectButton(buttonType);
            if (buttonType == 'consultation') {
              controller.scrollToForm();
            } else if (buttonType == 'contact') {
              controller.scrollToContact();
            }
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: (isSelected || isHovered) ? const Color(0xffc9a11f) : Colors.transparent,
                  width: 2,
                ),
              ),
            ),
            child: Text(text, style: const TextStyle(color: Colors.black)),
          ),
        ),
      );
    });
  }
}
