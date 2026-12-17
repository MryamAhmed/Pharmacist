import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../gen/assets.gen.dart';

class RatingWidget extends StatefulWidget {
  final double rating;
  final int maxRating;
  final Widget? filledWidget;
  final Widget? unfilledWidget;
  final Widget? halfFilledWidget;
  final double spacing;
  final bool interactive;
  final int size;
  final ValueChanged<double>? onChanged;

  const RatingWidget({
    super.key,
    required this.rating,
    this.filledWidget,
    this.unfilledWidget,
    this.halfFilledWidget,
    this.maxRating = 5,
    this.spacing = 4,
    this.interactive = true,
    this.onChanged,
    this.size = 18,
  });

  @override
  State<RatingWidget> createState() => _RatingWidgetState();
}

class _RatingWidgetState extends State<RatingWidget> {
  late double currentRating;

  @override
  void initState() {
    super.initState();
    currentRating = widget.rating;
  }

  void updateRating(double value) {
    if (!widget.interactive) return;

    setState(() => currentRating = value);
    widget.onChanged?.call(value);
  }

  @override
  Widget build(BuildContext context) {
    /// Resolve defaults ONCE (good practice)
    final Widget filledStar =
        widget.filledWidget ??
        Assets.images.icons.star.svg(
          width: widget.size.spMin,
          height: widget.size.spMin,
        );

    final Widget unfilledStar =
        widget.unfilledWidget ??
        Assets.images.icons.starUnfilled.svg(
          width: (widget.size * 1.5).spMin,
          height: (widget.size * 1.5).spMin,
        );

    return Row(
      children: List.generate(widget.maxRating, (index) {
        final int starIndex = index + 1;

        Widget star;

        if (starIndex <= currentRating.floor()) {
          star = filledStar;
        } else if (starIndex == currentRating.floor() + 1 &&
            currentRating % 1 != 0) {
          star = widget.halfFilledWidget ?? filledStar;
        } else {
          star = unfilledStar;
        }

        return Padding(
          padding: EdgeInsets.only(
            right: index == widget.maxRating - 1 ? 0 : widget.spacing,
          ),
          child: GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTapDown: (details) {
              if (!widget.interactive) return;

              final RenderBox box = context.findRenderObject() as RenderBox;
              final bool isHalf = details.localPosition.dx < box.size.width / 2;

              final double newRating = isHalf
                  ? starIndex - 0.5
                  : starIndex.toDouble();

              updateRating(newRating);
            },
            child: star,
          ),
        );
      }),
    );
  }
}
