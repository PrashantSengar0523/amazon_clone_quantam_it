
import 'package:your_gate/utils/constants/text_strings.dart';
import 'package:your_gate/utils/helpers/helper_functions.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/utils.dart';

import '../../../utils/constants/colors.dart';

class TTermsAndCondtionText extends StatelessWidget {
  final VoidCallback? termsOfService;
  final VoidCallback? privacyPolicy;
  const TTermsAndCondtionText({
    super.key,
    this.termsOfService,
    this.privacyPolicy,
  });

  @override
  Widget build(BuildContext context) {
        final isDark = THelperFunctions.isDarkMode(context);
            final textStyle = Theme.of(context).textTheme;

    return Expanded(
      child: RichText(
        text: TextSpan(
          text: "${TTexts.iAgreeTo.tr} ",
          style: textStyle.bodyMedium?.copyWith(color: isDark?TColors.textWhite: TColors.textPrimary, fontSize: 14),
          children: [
            TextSpan(
                text: "${TTexts.termsOfUse.tr.toString().toLowerCase()} ",
                style: textStyle.headlineMedium?.copyWith(
                    color: TColors.primary,
                    fontSize: 14,
                    fontWeight: FontWeight.w600),
                recognizer: TapGestureRecognizer()..onTap = termsOfService),
            TextSpan(
              text: "${TTexts.and.tr} ",
              style: textStyle.bodyMedium?.copyWith(
                  height: 1.2, color:isDark?TColors.textWhite: TColors.textPrimary, fontSize: 14),
            ),
            TextSpan(
                text: "${TTexts.privacyPolicy.tr.toString().toLowerCase()}",
                style: textStyle.headlineMedium?.copyWith(
                    color: TColors.primary,
                    fontSize: 14,
                    fontWeight: FontWeight.w600),
                recognizer: TapGestureRecognizer()..onTap = privacyPolicy),
          ],
        ),
      ),
    );
  }
}


