import 'package:flutter/material.dart';

import '../utliz/directionality_utils.dart';

class AutoDirection extends StatefulWidget {
  final String text;
  final Widget child;
  final void Function(bool isRTL)? onDirectionChange;

  const AutoDirection({
    required Key key,
    required this.text,
    required this.child,
    this.onDirectionChange,
  }) : super(key: key);

  @override
  _AutoDirectionState createState() => _AutoDirectionState();
}

class _AutoDirectionState extends State<AutoDirection> {
  late String text;
  late Widget childWidget;

  @override
  Widget build(BuildContext context) {
    text = widget.text;
    childWidget = widget.child;

    return Directionality(
        textDirection: DirectionalityUtils.isRTL(context, text)
            ? TextDirection.rtl
            : TextDirection.ltr,
        child: childWidget);
  }

  @override
  void didUpdateWidget(AutoDirection oldWidget) {
    if (DirectionalityUtils.isRTL(context, oldWidget.text) !=
        DirectionalityUtils.isRTL(context, widget.text)) {
      WidgetsBinding.instance.addPostFrameCallback((_) => widget
          .onDirectionChange
          ?.call(DirectionalityUtils.isRTL(context, widget.text)));
    }
    super.didUpdateWidget(oldWidget);
  }
}
