import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// Export screenutil so any file importing num_extensions gets .w, .h, .r, .sp
export 'package:flutter_screenutil/flutter_screenutil.dart';

/// Custom extensions on [num] for responsive sizing shorthands.
extension NumScreenUtil on num {
  /// Convenience: SizedBox with adaptive height
  SizedBox get verticalSpace => SizedBox(height: toDouble().h);

  /// Convenience: SizedBox with adaptive width
  SizedBox get horizontalSpace => SizedBox(width: toDouble().w);
}
