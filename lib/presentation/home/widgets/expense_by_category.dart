import 'package:dot_flutter/core/colors.dart';
import 'package:dot_flutter/core/methods.dart';
import 'package:dot_flutter/presentation/home/bloc/expense_bloc.dart';
import 'package:dot_flutter/presentation/home/bloc/expense_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class ExpenseByCategory extends StatelessWidget {
  const ExpenseByCategory({super.key});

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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 20,
        children: [
          Text(
            'Pengeluaran berdasarkan kategori',
            style: GoogleFonts.sourceSans3(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppColors.txtIMain,
            ),
          ),
          SizedBox(
            height: 130,
            child: BlocBuilder<ExpenseBloc, ExpenseState>(
              builder: (context, state) {
                if (state is ExpenseLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (state is ExpenseLoaded) {
                  final expenses = state.expenses;
                  if (expenses.isEmpty) {
                    return Center(child: Text('Belum ada pengeluaran.'));
                  }

                  final Map<String, double> categoryTotals = {};
                  for (var expense in expenses) {
                    categoryTotals[expense.category] =
                        (categoryTotals[expense.category] ?? 0) +
                            expense.amount;
                  }
                  final categories = categoryTotals.keys.toList();

                  return ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      final category = categories[index];
                      final total = categoryTotals[category]!;
                      final catData = categoryIconMap[category];
                      return Padding(
                        padding: const EdgeInsets.only(
                            right: 10, left: 10, bottom: 10),
                        child: Container(
                          width: 120,
                          height: 120,
                          padding: const EdgeInsets.only(left: 16, top: 16),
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
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 36,
                                height: 36,
                                padding: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color:
                                      catData?['bgColor'] ?? AppColors.bgYellow,
                                  borderRadius: BorderRadius.circular(50),
                                ),
                                child: catData != null
                                    ? SvgPicture.asset(catData['icon'],
                                        color: AppColors.txtIWhite)
                                    : Icon(Icons.category,
                                        color: AppColors.txtIWhite, size: 24),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                category,
                                style: GoogleFonts.sourceSans3(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.txtICaption,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Rp. ${formatRupiah(total)}',
                                style: GoogleFonts.sourceSans3(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.txtIMain,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          )
        ],
      ),
    );
  }
}
