import 'package:flutter/material.dart';

class Category {
  final String name;
  final IconData icon;
  final Color color;

  const Category({required this.name, required this.icon, required this.color});
}

class Activity {
  final String title;
  final String subtitle;
  final IconData icon;
  final String time;
  final Color color;

  const Activity({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.time,
    required this.color,
  });
}

class DashboardInfo {
  final String title;
  final String value;
  final String subtitle;
  final Color color;

  const DashboardInfo({
    required this.title,
    required this.value,
    required this.subtitle,
    required this.color,
  });
}
