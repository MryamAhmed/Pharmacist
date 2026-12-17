import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BottomNavItem extends StatelessWidget {
  const BottomNavItem({
    super.key,
    required this.selectedAsset,
    required this.unSelectedAsset,
    required this.index,
    required this.current,
    required this.onTap,
  });

  final dynamic selectedAsset;
  final dynamic unSelectedAsset;
  final int index;
  final int current;
  final void Function(int) onTap;

  @override
  Widget build(BuildContext context) {
    final bool selected = index == current;
    final asset = selected ? selectedAsset : unSelectedAsset;
    return GestureDetector(
      onTap: () => onTap(index),
      behavior: HitTestBehavior.opaque,
      child: asset != null
          ? asset.svg(width: 24.spMin, height: 24.spMin)
          : SizedBox(width: 24.spMin, height: 24.spMin),
    );
  }
}
