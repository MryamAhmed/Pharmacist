import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/values/app_colors.dart';

class BottomNavItem extends StatelessWidget {
  const BottomNavItem({
    super.key,
    required this.selectedAsset,
    required this.unSelectedAsset,
    required this.index,
    required this.current,
    required this.onTap,
    this.highlightWhenSelected = false,
  });

  final dynamic selectedAsset;
  final dynamic unSelectedAsset;
  final int index;
  final int current;
  final void Function(int) onTap;

  /// When true, the selected state is drawn as a filled primary circle with a
  /// white icon (the Figma "search" tab) instead of swapping the svg asset.
  final bool highlightWhenSelected;

  @override
  Widget build(BuildContext context) {
    final bool selected = index == current;
    return GestureDetector(
      onTap: () => onTap(index),
      behavior: HitTestBehavior.opaque,
      child: highlightWhenSelected ? _buildHighlighted(selected) : _buildIcon(selected),
    );
  }

  Widget _buildHighlighted(bool selected) {
    // Fixed outer size so the bar does not jump when the tab is selected.
    return SizedBox(
      width: 44.spMin,
      height: 44.spMin,
      child: Center(
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          width: selected ? 44.spMin : 24.spMin,
          height: selected ? 44.spMin : 24.spMin,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: selected ? AppColors.primaryColor : Colors.transparent,
          ),
          alignment: Alignment.center,
          child: unSelectedAsset.svg(
            width: selected ? 20.spMin : 24.spMin,
            height: selected ? 20.spMin : 24.spMin,
            colorFilter: selected
                ? const ColorFilter.mode(Colors.white, BlendMode.srcIn)
                : null,
          ),
        ),
      ),
    );
  }

  Widget _buildIcon(bool selected) {
    final asset = selected ? selectedAsset : unSelectedAsset;
    return asset != null
        ? asset.svg(width: 24.spMin, height: 24.spMin)
        : SizedBox(width: 24.spMin, height: 24.spMin);
  }
}
