import 'package:dot_flutter/presentation/home/pages/add_expense_page.dart';
import 'package:dot_flutter/presentation/home/pages/home_page.dart';
import 'package:flutter/material.dart';

final Map<String, WidgetBuilder> appRoutes = {
  '/': (context) => const HomePage(),
  '/add-expense': (context) => const AddExpensePage(),
};
