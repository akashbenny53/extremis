import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Todo {
  String title;
  String description;
  DateTime? startDate;
  DateTime? endDate;
  String category;

  Color categoryColor;

  RxBool isDone;

  Todo({
    required this.title,
    this.description = "",
    this.startDate,
    this.endDate,
    this.category = "Personal",

    this.categoryColor = const Color(0xFF2196F3),

    bool isDone = false,
  }) : isDone = isDone.obs;
}
