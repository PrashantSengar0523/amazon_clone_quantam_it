import 'package:your_gate/utils/constants/colors.dart';
import 'package:your_gate/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:async';


class CustomMarquee extends StatefulWidget {
  const CustomMarquee({super.key});

  @override
  State<CustomMarquee> createState() => _CustomMarqueeState();
}

class _CustomMarqueeState extends State<CustomMarquee> {
  final ScrollController _controller = ScrollController();
  double scrollSpeed = 50; // pixels per second

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => startScrolling());
  }

  void startScrolling() {
    Timer.periodic(const Duration(milliseconds: 50), (timer) {
      if (_controller.hasClients) {
        double newOffset = _controller.offset + scrollSpeed * 0.05;
        if (newOffset >= _controller.position.maxScrollExtent) {
          _controller.jumpTo(0);
        } else {
          _controller.jumpTo(newOffset);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 30,
      color: TColors.primary,
      child: ListView(
        controller: _controller,
        scrollDirection: Axis.horizontal,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          Row(
            children: List.generate(3, (_) => _buildContent()).expand((x) => x).toList(),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildContent() {
        final darkmode = THelperFunctions.isDarkMode(context);

    return [
      const SizedBox(width: 10),
      Text("Over India Except Crackers Banned States", style: GoogleFonts.manrope(fontSize: 14, fontWeight: FontWeight.w500,color: TColors.textWhite)),
      const SizedBox(width: 8),
      Image.asset("assets/icons/sparkle.png", height: 16, width: 16,color: darkmode?TColors.light:TColors.dark,),
      const SizedBox(width: 12),
       Text("Safe And Fast Delivery Available", style: GoogleFonts.manrope(fontSize: 14, fontWeight: FontWeight.w500,color: TColors.textWhite)),
      const SizedBox(width: 8),
      Image.asset("assets/icons/sparkle.png", height: 16, width: 16,color: darkmode?TColors.light:TColors.dark,),
      const SizedBox(width: 12),
       Text("Celebrate Responsibily - Stay Safe, Stay Happy", style: GoogleFonts.manrope(fontSize: 14, fontWeight: FontWeight.w500,color: TColors.textWhite)),
      const SizedBox(width: 8),
      Image.asset("assets/icons/sparkle.png", height: 16, width: 16,color: darkmode?TColors.light:TColors.dark,),
      const SizedBox(width: 12),
       Text("24x7 Support", style: GoogleFonts.manrope(fontSize: 14, fontWeight: FontWeight.w500,color: TColors.textWhite)),
    ];
  }
}
