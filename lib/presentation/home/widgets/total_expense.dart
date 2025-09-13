import 'package:dot_flutter/core/methods.dart';
import 'package:dot_flutter/presentation/home/bloc/expense_bloc.dart';
import 'package:dot_flutter/presentation/home/bloc/expense_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:dot_flutter/core/colors.dart';

class TotalExpense extends StatelessWidget {
  const TotalExpense({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: BlocBuilder<ExpenseBloc, ExpenseState>(
        builder: (context, state) {
          double totalToday = 0;
          double totalMonth = 0;

          if (state is ExpenseLoaded) {
            final expenses = state.expenses;
            final now = DateTime.now();
            final todayStr = now.toIso8601String().substring(0, 10);

            totalToday = expenses
                .where((e) =>
                    e.date.toIso8601String().substring(0, 10) == todayStr)
                .fold(0.0, (sum, e) => sum + e.amount);

            totalMonth = expenses
                .where(
                    (e) => e.date.year == now.year && e.date.month == now.month)
                .fold(0.0, (sum, e) => sum + e.amount);
          }

          return Row(
            children: [
              Expanded(
                child: _buildCard(
                    'Pengeluaranmu hari ini', totalToday, AppColors.bgPrimary),
              ),
              SizedBox(width: 19),
              Expanded(
                child: _buildCard('Pengeluaranmu bulan ini', totalMonth,
                    AppColors.bgSecondary),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildCard(String title, double total, Color color) {
    return Container(
      padding: const EdgeInsets.only(top: 14, left: 14, right: 14, bottom: 10),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 14,
        children: [
          SizedBox(
            width: 98,
            height: 36,
            child: Text(
              splitTitle(title),
              style: GoogleFonts.sourceSans3(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.txtIWhite,
                letterSpacing: 0,
              ),
              textAlign: TextAlign.left,
            ),
          ),
          Text(
            'Rp. ${formatRupiah(total)}',
            style: GoogleFonts.sourceSans3(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColors.txtIWhite,
              letterSpacing: 0,
            ),
          ),
        ],
      ),
    );
  }
}
