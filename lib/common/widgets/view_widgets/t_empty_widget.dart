
import 'package:your_gate/utils/constants/colors.dart';
import 'package:your_gate/utils/constants/image_strings.dart';
import 'package:your_gate/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class TEmptyWidget extends StatelessWidget {
  
  final String? message;

  const TEmptyWidget({
    super.key,
    this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ImageIcon(AssetImage(TImages.appEmpty),size: 60,color: TColors.primary,),
          const SizedBox(height: TSizes.defaultSpace),
          Text(
            message ?? "No Data",
          ),
          
        ],
      ),
    );
  }
}
