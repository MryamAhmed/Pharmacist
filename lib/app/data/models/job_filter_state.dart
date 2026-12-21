import 'package:flutter/material.dart';

import 'job_filter_request_model.dart';
import 'lookup_response_model.dart';

/// One removable chip shown on the search screen for an active filter.
class ActiveFilter {
  ActiveFilter({required this.label, required this.remove});
  final String label;

  /// Removes just this item from the given state.
  final void Function(JobFilterState state) remove;
}

/// What the user picked on the filter screen. Empty = no filter at all.
class JobFilterState {
  JobFilterState({
    this.city,
    List<LookupResponseModel>? jobTypes,
    List<LookupResponseModel>? workPlaces,
    this.positionLevel,
    this.salary,
    this.experience,
  }) : jobTypes = jobTypes ?? [],
       workPlaces = workPlaces ?? [];

  LookupResponseModel? city;
  List<LookupResponseModel> jobTypes;
  List<LookupResponseModel> workPlaces;
  LookupResponseModel? positionLevel;

  /// Only set when the user actually moved the salary slider.
  RangeValues? salary;
  int? experience;

  bool get isEmpty =>
      city == null &&
      jobTypes.isEmpty &&
      workPlaces.isEmpty &&
      positionLevel == null &&
      salary == null &&
      experience == null;

  /// Request body: only the filters that are set.
  JobFilterRequest toRequest() => JobFilterRequest(
    cityId: city?.id,
    minHourRate: salary?.start.toInt(),
    maxHourRate: salary?.end.toInt(),
    jobType: jobTypes.isEmpty ? null : jobTypes.map((e) => e.id ?? 0).toList(),
    workplaceType: workPlaces.isEmpty
        ? null
        : workPlaces.map((e) => e.id ?? 0).toList(),
    positionLevel: positionLevel?.id,
    experience: experience,
  );

  /// One chip per selected item, each knowing how to remove itself.
  /// [yearsLabel] is the localized word for "years".
  List<ActiveFilter> activeFilters({required String yearsLabel}) => [
    if (city != null)
      ActiveFilter(label: city!.name ?? '', remove: (s) => s.city = null),
    for (final type in jobTypes)
      ActiveFilter(
        label: type.name ?? '',
        remove: (s) => s.jobTypes.removeWhere((e) => e.id == type.id),
      ),
    for (final place in workPlaces)
      ActiveFilter(
        label: place.name ?? '',
        remove: (s) => s.workPlaces.removeWhere((e) => e.id == place.id),
      ),
    if (positionLevel != null)
      ActiveFilter(
        label: positionLevel!.name ?? '',
        remove: (s) => s.positionLevel = null,
      ),
    if (salary != null)
      ActiveFilter(
        label: '${salary!.start.round()}K - ${salary!.end.round()}K',
        remove: (s) => s.salary = null,
      ),
    if (experience != null)
      ActiveFilter(
        label: '$experience $yearsLabel',
        remove: (s) => s.experience = null,
      ),
  ];
}
