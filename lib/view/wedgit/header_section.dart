import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/constants/images.dart';
import '../../core/constants/text_styles.dart';

class HeaderSection extends StatelessWidget {
  const HeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: const AssetImage(AppImage.background),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            Colors.black.withOpacity(0.6),
            BlendMode.darken,
          ),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppSizes.responsiveWidth(context, 0.05),
          vertical: AppSizes.responsiveHeight(context, 0.05),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              flex: 2,
              child: Image.asset(
                AppImage.logo,
                fit: BoxFit.contain,
              ),
            ),
            Flexible(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      'headertitle'.tr,
                      style: AppTextStyles.titleLarge(context).copyWith(
                        fontSize: AppSizes.responsiveValue(
                          context,
                          20.0,
                          24.0,
                          28.0,
                        ),
                      ),
                      textAlign: TextAlign.right,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  SizedBox(height: AppSizes.responsiveHeight(context, 0.02)),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      'headertitle2'.tr,
                      style: AppTextStyles.titleLarge(context).copyWith(
                        fontSize: AppSizes.responsiveValue(
                          context,
                          16.0,
                          20.0,
                          24.0,
                        ),
                      ),
                      textAlign: TextAlign.right,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  SizedBox(height: AppSizes.responsiveHeight(context, 0.02)),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      'headertitle3'.tr,
                      style: AppTextStyles.titleLarge(context).copyWith(
                        fontSize: AppSizes.responsiveValue(
                          context,
                          12.0,
                          16.0,
                          18.0,
                        ),
                      ),
                      textAlign: TextAlign.right,
                      maxLines: 6,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  SizedBox(height: AppSizes.responsiveHeight(context, 0.02)),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      'headertitle4'.tr,
                      style: AppTextStyles.titleLarge(context).copyWith(
                        fontSize: AppSizes.responsiveValue(
                          context,
                          12.0,
                          16.0,
                          18.0,
                        ),
                      ),
                      textAlign: TextAlign.right,
                      maxLines: 6,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
