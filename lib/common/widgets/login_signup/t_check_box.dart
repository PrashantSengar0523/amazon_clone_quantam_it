import 'package:flutter/material.dart';

import '../../../utils/constants/colors.dart';

class TCheckBox extends StatelessWidget {
  final bool isChecked;
  final VoidCallback onTap;
  final Color activeColor;
  final Color borderColor;
  final IconData icon;
  final Color iconColor;

  const TCheckBox({
    super.key,
    required this.isChecked,
    required this.onTap,
    this.activeColor = TColors.primary, // Default color
    this.borderColor = TColors.grey, // Default border color
    this.icon = Icons.check, // Default check icon
    this.iconColor = TColors.white, // Default icon color
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 24,
        height: 24,
        decoration: BoxDecoration(
          color: isChecked ? activeColor : Colors.transparent,
          borderRadius: BorderRadius.circular(5),
          border: Border.all(color:isChecked? Colors.transparent:borderColor, width: 1.2),
        ),
        child: isChecked
            ? Icon(icon, size: 16, color: iconColor)
            : null, // Show icon only when checked
      ),
    );
  }
}
