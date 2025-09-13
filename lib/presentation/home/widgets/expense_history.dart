import 'package:dot_flutter/core/colors.dart';
import 'package:dot_flutter/core/methods.dart';
import 'package:dot_flutter/presentation/home/bloc/expense_bloc.dart';
import 'package:dot_flutter/presentation/home/bloc/expense_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class ExpenseHistory extends StatelessWidget {
  const ExpenseHistory({super.key});

  @override
  Widget build(BuildContext context) {
    final Map<String, Map<String, dynamic>> categoryIconMap = {
      'Makanan': {
        'icon': 'assets/icons/food.svg',
        'bgColor': AppColors.bgYellow
      },
      'Internet': {
        'icon': 'assets/icons/internet.svg',
        'bgColor': AppColors.bgBlue3
      },
      'Edukasi': {
        'icon': 'assets/icons/education.svg',
        'bgColor': AppColors.bgOrange
      },
      'Hadiah': {'icon': 'assets/icons/gift.svg', 'bgColor': AppColors.bgRed},
      'Transport': {
        'icon': 'assets/icons/transport.svg',
        'bgColor': AppColors.bgPurple1
      },
      'Belanja': {
        'icon': 'assets/icons/shopping.svg',
        'bgColor': AppColors.bgGreen
      },
      'Alat Rumah': {
        'icon': 'assets/icons/home.svg',
        'bgColor': AppColors.bgPurple2
      },
      'Olahraga': {
        'icon': 'assets/icons/sport.svg',
        'bgColor': AppColors.bgBlue2
      },
      'Hiburan': {
        'icon': 'assets/icons/entertainment.svg',
        'bgColor': AppColors.bgBlue1
      },
    };

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: BlocBuilder<ExpenseBloc, ExpenseState>(
        builder: (context, state) {
          if (state is ExpenseLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is ExpenseLoaded) {
            final expenses = state.expenses;
            if (expenses.isEmpty) {
              return const Center(child: Text('Belum ada pengeluaran.'));
            }

            final Map<String, List> grouped = {};
            for (var expense in expenses) {
              final dateStr = expense.date.toIso8601String().substring(0, 10);
              grouped.putIfAbsent(dateStr, () => []).add(expense);
            }

            final sortedDates = grouped.keys.toList()
              ..sort((a, b) => b.compareTo(a));

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final dateStr in sortedDates)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Text(
                          getLabel(DateTime.parse(dateStr)),
                          style: GoogleFonts.sourceSans3(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: AppColors.txtIMain,
                          ),
                        ),
                      ),
                      ...grouped[dateStr]!.map((expense) {
                        final catData = categoryIconMap[expense.category];
                        Widget leadingIcon = catData != null
                            ? SvgPicture.asset(
                                catData['icon'],
                                width: 24,
                                height: 24,
                                color: catData['bgColor'],
                              )
                            : Icon(Icons.category,
                                color: AppColors.bdLight, size: 24);
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 22, horizontal: 14),
                            decoration: BoxDecoration(
                              color: AppColors.bgWhite,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color:
                                      const Color(0xFF000000).withOpacity(0.08),
                                  spreadRadius: 4,
                                  blurRadius: 8,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                leadingIcon,
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    expense.name,
                                    style: GoogleFonts.sourceSans3(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.txtIMain,
                                    ),
                                  ),
                                ),
                                Text(
                                  'Rp ${formatRupiah(expense.amount)}',
                                  style: GoogleFonts.sourceSans3(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 0,
                                    color: AppColors.txtIMain,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
              ],
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
