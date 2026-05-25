import 'package:flutter/material.dart';

class SlideModel {
  final String icon;
  final String title;
  final String subtitle;
  final Widget Function(BuildContext context) visualBuilder;

  const SlideModel({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.visualBuilder,
  });
}
