
import 'package:your_gate/common/widgets/images/t_circular_image.dart';
import 'package:your_gate/utils/formatters/formatter.dart';
import 'package:your_gate/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../common/widgets/containers/rounded_container.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/image_strings.dart';
import '../../../../../utils/constants/sizes.dart';

class ReviewCard extends StatelessWidget {
  final String userName;
  final String reviewText;
  final DateTime reviewDate;
  final double rating;

  const ReviewCard({
    super.key,
    required this.userName,
    required this.reviewText,
    required this.reviewDate,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFunctions.isDarkMode(context);
    final textTheme = Theme.of(context).textTheme;

    return TRoundedContainer(
      backgroundColor: isDark ? TColors.darkerGrey : TColors.lightGrey,
      margin: const EdgeInsets.only(bottom: TSizes.sm/1.5,top: TSizes.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(Iconsax.user,size: TSizes.iconSm,),
              const SizedBox(width: TSizes.spaceBtwItems / 1.5),
              Text(
                userName,
                style: textTheme.headlineSmall?.copyWith(fontSize: TSizes.fontSizeSm),
              ),
              const Spacer(),
              Text(
                TFormatter.formatDate(reviewDate),
                style: textTheme.labelMedium,
              ),
            ],
          ),
          const SizedBox(height: TSizes.spaceBtwItems / 2),
          Text(
            reviewText,
            style: textTheme.bodyMedium?.copyWith(fontSize: TSizes.fontSizeSm / 1.1),
          ),
          const SizedBox(height: TSizes.spaceBtwItems / 2),
          Row(
            children: List.generate(5, (index) {
              return Icon(
                Iconsax.star5,
                color: index < rating.floor()
                    ? Colors.amber
                    : ( Colors.grey),
                size: 20,
              );
            }),
          ),
        ],
      ),
    );
  }
}
