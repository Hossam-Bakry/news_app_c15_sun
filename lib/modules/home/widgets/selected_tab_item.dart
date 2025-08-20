import 'package:flutter/material.dart';
import 'package:news_app_c15_sun/models/source_data_model.dart';

class SelectedTabItem extends StatelessWidget {
  final SourceDetailsModel sourceData;
  final bool isSelected;

  const SelectedTabItem({
    super.key,
    required this.sourceData,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return Text(
      sourceData.name,
      style: theme.textTheme.bodyMedium?.copyWith(
        fontSize: isSelected ? 16 : 14,
        fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
      ),
    );
  }
}
