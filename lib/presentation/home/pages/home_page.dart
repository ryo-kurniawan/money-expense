import 'package:dot_flutter/core/colors.dart';
import 'package:dot_flutter/presentation/home/bloc/expense_bloc.dart';
import 'package:dot_flutter/presentation/home/bloc/expense_event.dart';
import 'package:dot_flutter/presentation/home/widgets/expense_by_category.dart';
import 'package:dot_flutter/presentation/home/widgets/expense_history.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:dot_flutter/presentation/home/widgets/total_expense.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    context.read<ExpenseBloc>().add(LoadExpenses());
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    );
    return Scaffold(
        backgroundColor: AppColors.bgWhite,
        body: SafeArea(
            child: SingleChildScrollView(
          child: Column(
            spacing: 20,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Halo, User!',
                      style: GoogleFonts.sourceSans3(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppColors.txtIMain,
                      ),
                    ),
                    Text(
                      'Jangan lupa catat keuanganmu setiap hari!',
                      style: GoogleFonts.sourceSans3(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: AppColors.txtICaption,
                      ),
                    )
                  ],
                ),
              ),
              const TotalExpense(),
              const ExpenseByCategory(),
              const ExpenseHistory(),
            ],
          ),
        )),
        floatingActionButton: FloatingActionButton(
          backgroundColor: AppColors.bgPrimary,
          foregroundColor: AppColors.txtIWhite,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(50),
          ),
          onPressed: () {
            Navigator.pushNamed(context, '/add-expense');
          },
          child: const Icon(Icons.add),
        ));
  }
}
