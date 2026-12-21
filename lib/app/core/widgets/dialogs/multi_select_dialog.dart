import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../values/app_values.dart';
import '../../values/localization/local_keys.dart';

class MultiSelectDialog<T> extends StatelessWidget {
  final List<T> items;
  final List<T> selectedValues;
  final String Function(T) itemLabel;
  final Function(List<T>) onSubmit;
  final String? title;

  const MultiSelectDialog({
    super.key,
    required this.items,
    required this.selectedValues,
    required this.itemLabel,
    required this.onSubmit,
    this.title,
  });

  @override
  Widget build(BuildContext context) {
    final tempSelected = List<T>.from(selectedValues).obs;

    return AlertDialog(
      contentPadding: const EdgeInsets.all(AppPadding.p8),
      title: Text(title ?? LocalKeys.kSelectHere.tr),
      content: SizedBox(
        width: double.maxFinite,
        child: Obx(
          () => ListView(
            shrinkWrap: true,
            children: items.map((item) {
              final isSelected = tempSelected.contains(item);

              return CheckboxListTile(
                value: isSelected,
                title: Text(itemLabel(item)),
                onChanged: (checked) {
                  if (checked == true) {
                    tempSelected.add(item);
                  } else {
                    tempSelected.remove(item);
                  }
                },
              );
            }).toList(),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Get.back(),
          // Plain Text: AppText (LayoutBuilder) breaks AlertDialog's intrinsic sizing.
          child: Text(LocalKeys.kCancel.tr),
        ),
        TextButton(
          onPressed: () {
            onSubmit(tempSelected.toList());
            Get.back();
          },
          child: Text(LocalKeys.kOk.tr),
        ),
      ],
    );
  }
}
