import 'package:flutter/material.dart';
import 'package:medigaze_app/utils/app_colors.dart';

class LabelValueText extends StatelessWidget {
  final String label;
  final String? value; // ✅ nullable
  final Color labelColor;
  final Color valueColor;
  final int maxLines;
  final int labelFlex;
  final int valueFlex;

  const LabelValueText({
    super.key,
    required this.label,
    required this.value,
    required this.labelFlex,
    required this.valueFlex,
    this.labelColor = AppColors.grey_dark,
    this.valueColor = AppColors.black,
    this.maxLines = 3,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: labelFlex,
          child: Text(
            label,
            style: TextStyle(color: labelColor),
            maxLines: maxLines,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        Expanded(
          flex: valueFlex,
          child: Text(
            displayValue(value), // ✅ safe now
            style: TextStyle(
              color: valueColor,
              fontWeight: FontWeight.w500,
            ),
            maxLines: maxLines,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  String displayValue(String? value) {
    if (value == null) return 'NA';

    final trimmed = value.trim();

    if (trimmed.isEmpty || trimmed.toUpperCase() == 'NA') {
      return 'NA';
    }

    return trimmed;
  }
}
