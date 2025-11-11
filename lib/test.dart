import 'package:your_gate/common/widgets/containers/circular_container.dart';
import 'package:your_gate/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class Test extends StatelessWidget {
  const Test({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children:[ Container(
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(11)),
          child: Row(
            children: [
              Column(
                children: [
                  TCircularContainer(
                    height: 48,
                    width: 48,
                    backgroundColor: TColors.primary,
                    child: Icon(Iconsax.home1),
                  ),
                  Text("Home",style: TextStyle(color: TColors.primary),),
                ],
              ),
              Column(
                children: [
                  TCircularContainer(
                    height: 48,
                    width: 48,
                    backgroundColor: Colors.transparent,
                    child: Icon(Iconsax.home1),
                  ),
                  Text("Home"),
                ],
              ),
            ],
          ),
        ),]
      ),
    );
  }
}
