import 'package:flutter_screenutil/flutter_screenutil.dart';

T require<T>(T? value, [String? message]) {
  if (value == null) {
    throw Exception(message ?? 'Value must not be null');
  }

  return value;
}

extension TspExt on num {
  double get tsp => spMin == 0 ? toDouble() : spMin;
}
