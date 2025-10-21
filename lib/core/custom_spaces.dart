import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'constant.dart';

class VerticalSpace extends StatelessWidget {
  const VerticalSpace({super.key, required this.space});

  final double space;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: space.h,
    );
  }
}

class HorizontalSpace extends StatelessWidget {
  const HorizontalSpace({super.key, required this.space});

  final double space;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: space.w,
    );
  }
}
