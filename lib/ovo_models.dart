import 'package:flutter/material.dart';

class Service {
  final IconData icon;
  final String label;

  const Service({required this.icon, required this.label});
}

class TabInfo {
  final String label;
  final List<Service> services;

  const TabInfo({required this.label, required this.services});
}
