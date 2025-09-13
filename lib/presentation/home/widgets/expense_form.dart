import 'package:dot_flutter/core/colors.dart';
import 'package:dot_flutter/data/models/expense.dart';
import 'package:dot_flutter/presentation/home/bloc/expense_bloc.dart';
import 'package:dot_flutter/presentation/home/bloc/expense_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class ExpenseForm extends StatefulWidget {
  const ExpenseForm({super.key});

  @override
  State<ExpenseForm> createState() => _ExpenseFormState();
}

class _ExpenseFormState extends State<ExpenseForm> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  String? _selectedCategory;
  DateTime? _selectedDate;

  final List<Map<String, dynamic>> categories = [
    {
      'name': 'Makanan',
      'icon': 'assets/icons/food.svg',
      'bg_color': AppColors.bgYellow
    },
    {
      'name': 'Internet',
      'icon': 'assets/icons/internet.svg',
      'bg_color': AppColors.bgBlue3
    },
    {
      'name': 'Edukasi',
      'icon': 'assets/icons/education.svg',
      'bg_color': AppColors.bgOrange
    },
    {
      'name': 'Hadiah',
      'icon': 'assets/icons/gift.svg',
      'bg_color': AppColors.bgRed
    },
    {
      'name': 'Transport',
      'icon': 'assets/icons/transport.svg',
      'bg_color': AppColors.bgPurple1
    },
    {
      'name': 'Belanja',
      'icon': 'assets/icons/shopping.svg',
      'bg_color': AppColors.bgGreen
    },
    {
      'name': 'Alat Rumah',
      'icon': 'assets/icons/home.svg',
      'bg_color': AppColors.bgPurple2
    },
    {
      'name': 'Olahraga',
      'icon': 'assets/icons/sport.svg',
      'bg_color': AppColors.bgBlue2
    },
    {
      'name': 'Hiburan',
      'icon': 'assets/icons/entertainment.svg',
      'bg_color': AppColors.bgBlue1
    },
  ];

  String? get formattedDate {
    if (_selectedDate == null) return null;
    const days = [
      'Senin',
      'Selasa',
      'Rabu',
      'Kamis',
      'Jumat',
      'Sabtu',
      'Minggu'
    ];
    const months = [
      'Januari',
      'Februari',
      'Maret',
      'April',
      'Mei',
      'Juni',
      'Juli',
      'Agustus',
      'September',
      'Oktober',
      'November',
      'Desember'
    ];
    final weekday = days[_selectedDate!.weekday - 1];
    final day = _selectedDate!.day;
    final month = months[_selectedDate!.month - 1];
    final year = _selectedDate!.year;
    return '$weekday, $day $month $year';
  }

  @override
  void initState() {
    super.initState();
    _amountController.addListener(() {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        spacing: 20,
        children: [
          TextFormField(
              controller: _nameController,
              style: GoogleFonts.sourceSans3(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                letterSpacing: 0,
                color: AppColors.txtIMain,
              ),
              decoration: InputDecoration(
                hintText: 'Nama Pengeluaran',
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: AppColors.bdLight, width: 1),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: AppColors.bgPrimary, width: 2),
                ),
              )),
          TextFormField(
            readOnly: true,
            style: GoogleFonts.sourceSans3(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              letterSpacing: 0,
              color: AppColors.txtIMain,
            ),
            decoration: InputDecoration(
              hintText: _selectedCategory ?? 'Kategori',
              prefixIcon: SvgPicture.asset(
                _selectedCategory != null
                    ? categories.firstWhere(
                        (cat) => cat['name'] == _selectedCategory)['icon']
                    : 'assets/icons/food.svg',
                width: 24,
                height: 24,
                color: _selectedCategory != null
                    ? categories.firstWhere(
                        (cat) => cat['name'] == _selectedCategory)['bg_color']
                    : AppColors.bdLight,
              ),
              prefixIconConstraints: const BoxConstraints(
                minWidth: 46,
                minHeight: 24,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: AppColors.bdLight, width: 1),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: AppColors.bgPrimary, width: 2),
              ),
              suffixIcon: SvgPicture.asset(
                'assets/icons/arrow-right-bullet.svg',
                width: 24,
                height: 24,
              ),
              suffixIconConstraints: const BoxConstraints(
                minWidth: 46,
                minHeight: 24,
              ),
            ),
            onTap: () async {
              final selected = await showModalBottomSheet<Map<String, dynamic>>(
                context: context,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(12),
                  ),
                ),
                backgroundColor: AppColors.bgWhite,
                builder: (context) {
                  return Padding(
                    padding:
                        const EdgeInsets.only(top: 24, left: 28, right: 28),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Pilih Kategori',
                                style: GoogleFonts.sourceSans3(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.txtIMain,
                                )),
                            IconButton(
                              icon: Icon(
                                Icons.close,
                                color: AppColors.txtICaption,
                              ),
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                            )
                          ],
                        ),
                        const SizedBox(height: 24),
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            mainAxisSpacing: 16,
                            crossAxisSpacing: 16,
                            childAspectRatio: 1,
                          ),
                          itemCount: categories.length,
                          itemBuilder: (context, index) {
                            final cat = categories[index];
                            return GestureDetector(
                              onTap: () => Navigator.of(context).pop(cat),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: AppColors.bgWhite,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      width: 36,
                                      height: 36,
                                      padding: const EdgeInsets.all(6),
                                      decoration: BoxDecoration(
                                        color: cat['bg_color'],
                                        borderRadius: BorderRadius.circular(50),
                                      ),
                                      child: SvgPicture.asset(cat['icon']!,
                                          width: 24, height: 24),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      cat['name']!,
                                      style: GoogleFonts.sourceSans3(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.txtIMain,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 24),
                      ],
                    ),
                  );
                },
              );
              if (selected != null) {
                setState(() {
                  _selectedCategory = selected['name'];
                });
              }
            },
          ),
          TextFormField(
            readOnly: true,
            style: GoogleFonts.sourceSans3(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              letterSpacing: 0,
              color: AppColors.txtIMain,
            ),
            decoration: InputDecoration(
              hintText: formattedDate ?? 'Tanggal Pengeluaran',
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: AppColors.bdLight, width: 1),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: AppColors.bgPrimary, width: 2),
              ),
              suffixIcon: Icon(Icons.calendar_month, color: AppColors.txtIHint),
            ),
            onTap: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: DateTime.now(),
                firstDate: DateTime(2020),
                lastDate: DateTime(2100),
              );
              if (picked != null) {
                setState(() => _selectedDate = picked);
              }
            },
          ),
          TextFormField(
            controller: _amountController,
            style: GoogleFonts.sourceSans3(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              letterSpacing: 0,
              color: AppColors.txtIMain,
            ),
            decoration: InputDecoration(
              hintText: 'Nominal',
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: AppColors.bdLight, width: 1),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: AppColors.bgPrimary, width: 2),
              ),
              prefixText: _amountController.text.isNotEmpty ? 'Rp. ' : '',
              prefixStyle: _amountController.text.isNotEmpty
                  ? GoogleFonts.sourceSans3(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      letterSpacing: 0,
                      color: AppColors.txtIMain,
                    )
                  : null,
            ),
            keyboardType: TextInputType.number,
          ),
          ElevatedButton(
            onPressed: () {
              if (_nameController.text.isNotEmpty &&
                  _amountController.text.isNotEmpty &&
                  _selectedCategory != null &&
                  _selectedDate != null) {
                final expense = Expense(
                  name: _nameController.text,
                  category: _selectedCategory!,
                  date: _selectedDate!,
                  amount: double.tryParse(_amountController.text) ?? 0,
                );
                context.read<ExpenseBloc>().add(AddExpense(expense));
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.bgPrimary,
              foregroundColor: AppColors.txtIWhite,
              minimumSize: const Size.fromHeight(48),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            child: Text(
              'Simpan',
              style: GoogleFonts.sourceSans3(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.txtIWhite,
              ),
            ),
          )
        ],
      ),
    );
  }
}
