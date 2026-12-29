import 'package:flutter/material.dart';
import 'package:job_finder/app/core/widgets/app_text.dart';

import '../values/app_colors.dart';
import '../values/app_text_style.dart';
import '../values/app_values.dart';
import 'app_custom_drop_down.dart';

class FormDropdown<T> extends FormField<T> {
  FormDropdown({
    super.key,
    required List<T> items,
    T? initialValue,
    required String Function(T item) itemLabel,
    String? hint,
    FormFieldValidator<T>? validator,
    required ValueChanged<T?> onChanged,
  }) : super(
         initialValue: initialValue,
         validator: validator,
         builder: (field) {
           return Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             children: [
               AppCustomDropDown<T>(
                 items: items,
                 // A value missing from the list (list reloading or replaced)
                 // would trip DropdownButton's assert.
                 value: items.contains(field.value) ? field.value : null,
                 hint: hint,
                 itemLabel: itemLabel,
                 onChanged: (value) {
                   field.didChange(value);
                   onChanged(value);
                 },
               ),
               if (field.hasError)
                 Padding(
                   padding: const EdgeInsetsDirectional.only(
                     top: AppPadding.p6,
                     start: AppPadding.p16,
                   ),
                   child: AppText(
                     text: field.errorText ?? "",
                     style: AppTextStyles.englishLight14.copyWith(
                       color: AppColors.errorRed,
                     ),
                   ),
                 ),
             ],
           );
         },
       );

  @override
  FormFieldState<T> createState() => _FormDropdownState<T>();
}

class _FormDropdownState<T> extends FormFieldState<T> {
  /// FormField reads `initialValue` only once; follow later changes so a
  /// selection the controller cleared is cleared here too.
  @override
  void didUpdateWidget(FormField<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialValue != oldWidget.initialValue) {
      setValue(widget.initialValue);
    }
  }
}
