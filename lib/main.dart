import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'data/expense_repository.dart';
import 'logic/expense_cubit.dart';
import 'presentation/expense_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Pastel colors
    const pastelTeal = Color(0xFFB2DFDB);
    const pastelPink = Color(0xFFFFCDD2);
    const pastelLavender = Color(0xFFE1BEE7);

    final colorScheme = ColorScheme.fromSeed(
      seedColor: pastelTeal,
      brightness: Brightness.light,
    ).copyWith(
      primary: pastelTeal,
      secondary: pastelLavender,
      surface: Colors.white,
      background: const Color(0xFFFFF8FB),
    );

    return RepositoryProvider(
      create: (_) => ExpenseRepository(),
      child: BlocProvider(
        create: (context) => ExpenseCubit(context.read<ExpenseRepository>()),
        child: MaterialApp(
          debugShowCheckedModeBanner: false, // hides DEBUG ribbon
          title: 'SoftSpend',
          theme: ThemeData(
            colorScheme: colorScheme,
            scaffoldBackgroundColor: colorScheme.background,
            appBarTheme: AppBarTheme(
              backgroundColor: pastelPink,
              foregroundColor: Colors.black87,
              elevation: 0,
              centerTitle: true,
            ),
            inputDecorationTheme: InputDecorationTheme(
              filled: true,
              fillColor: Colors.white.withOpacity(0.9),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(
                  color: pastelLavender.withOpacity(0.8),
                  width: 1.6,
                ),
              ),
            ),
            checkboxTheme: CheckboxThemeData(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            snackBarTheme: const SnackBarThemeData(
              behavior: SnackBarBehavior.floating,
            ),
            useMaterial3: true,
          ),
          home: const ExpensePage(),
        ),
      ),
    );
  }
}
