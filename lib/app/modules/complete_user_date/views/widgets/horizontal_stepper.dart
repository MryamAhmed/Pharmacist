import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:job_finder/app/core/values/app_colors.dart';

class HorizontalStepper extends StatelessWidget {
  final int currentStep;
  final int totalSteps;
  final double? width;

  const HorizontalStepper({
    super.key,
    required this.currentStep,
    required this.totalSteps,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: width,
        child: Row(
          children: List.generate(totalSteps, (index) {
            final isCompleted = index < currentStep;
            final isCurrent = index == currentStep;

            return Builder(
              builder: (context) {
                final content = Row(
                  children: [
                    Container(
                      width: 24.spMin,
                      height: 24.spMin,
                      decoration: BoxDecoration(
                        color: isCompleted
                            ? AppColors.primaryColor
                            : isCurrent
                            ? AppColors.whiteText
                            : AppColors.whiteText,
                        border: Border.all(
                          color: isCompleted
                              ? AppColors.primaryColor
                              : isCurrent
                              ? AppColors.primaryColor
                              : AppColors.mediumGray,
                          width: 2.spMin,
                        ),
                        shape: BoxShape.circle,
                      ),
                      child: isCompleted
                          ? Icon(
                              Icons.check,
                              size: 18.spMin,
                              color: AppColors.whiteText,
                            )
                          : isCurrent
                          ? Icon(
                              Icons.circle,
                              size: 10.spMin,
                              color: AppColors.primaryColor,
                            )
                          : null,
                    ),
                    // Line (hidden after last step)
                    if (index != totalSteps - 1)
                      Expanded(
                        child: Container(
                          height: 2,
                          color: isCompleted
                              ? AppColors.primaryColor
                              : AppColors.mediumGray,
                        ),
                      ),
                  ],
                );
                if (index == totalSteps - 1) {
                  return content;
                }
                return Expanded(child: content);
              },
            );
          }),
        ),
      ),
    );
  }
}
