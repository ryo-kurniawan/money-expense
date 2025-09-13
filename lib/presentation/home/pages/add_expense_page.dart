import 'dart:core';

import 'package:dot_flutter/core/colors.dart';
import 'package:dot_flutter/presentation/home/bloc/expense_bloc.dart';
import 'package:dot_flutter/presentation/home/bloc/expense_state.dart';
import 'package:dot_flutter/presentation/home/widgets/expense_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class AddExpensePage extends StatefulWidget {
  const AddExpensePage({super.key});

  @override
  State<AddExpensePage> createState() => _AddExpensePageState();
}

class _AddExpensePageState extends State<AddExpensePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.bgWhite,
        appBar: AppBar(
          backgroundColor: AppColors.bgWhite,
          leading: GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            child: SvgPicture.asset(
              'assets/icons/arrow-left.svg',
              width: 24,
              height: 24,
              color: AppColors.txtIMain,
            ),
          ),
          leadingWidth: 36,
          centerTitle: true,
          title: Text(
            'Tambah Pengeluaran Baru',
            style: GoogleFonts.sourceSans3(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColors.txtIMain,
            ),
          ),
        ),
        body: BlocListener<ExpenseBloc, ExpenseState>(
          listener: (context, state) {
            if (state is ExpenseLoaded) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Pengeluaran berhasil disimpan!')),
              );
              Navigator.of(context).pop();
            }
            if (state is ExpenseError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Gagal menyimpan: ${state.message}')),
              );
            }
          },
          child: ExpenseForm(),
        ));
  }
}
