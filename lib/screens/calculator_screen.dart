import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/app_colors.dart';
import '../providers/calculator_provider.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  bool _isScientific = false;

  @override
  Widget build(BuildContext context) {
    final calcProvider = Provider.of<CalculatorProvider>(context);

    return Scaffold(
      backgroundColor: AppColors.midnightViolet,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 2,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                color: AppColors.midnightViolet,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      calcProvider.input,
                      style: const TextStyle(
                        color: AppColors.alabasterGrey,
                        fontSize: 28,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      calcProvider.result,
                      style: const TextStyle(
                        color: AppColors.alabasterGrey,
                        fontSize: 56,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            GestureDetector(
              onTap: () {
                setState(() {
                  _isScientific = !_isScientific;
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                margin: const EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(
                  color: AppColors.blackberryCream,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  _isScientific ? "Scientific Mode (On)" : "Standard Mode",
                  style: const TextStyle(color: AppColors.alabasterGrey, fontSize: 12),
                ),
              ),
            ),

            Expanded(
              flex: 4,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: AppColors.black,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(40),
                    topRight: Radius.circular(40),
                  ),
                ),
                child: Column(
                  children: [
                    _buildRow(['AC', '⌫', '%', '÷'], AppColors.royalPlum),
                    _buildRow(['7', '8', '9', 'x'], AppColors.blackberryCream),
                    _buildRow(['4', '5', '6', '-'], AppColors.blackberryCream),
                    _buildRow(['1', '2', '3', '+'], AppColors.blackberryCream),
                    Expanded(
                      child: Row(
                        children: [
                          _buildButton('0', flex: 2, color: AppColors.blackberryCream),
                          _buildButton('.', color: AppColors.blackberryCream),
                          _buildButton('=', color: AppColors.royalPlum),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRow(List<String> labels, Color defaultColor) {
    return Expanded(
      child: Row(
        children: labels.map((label) {
          Color btnColor = defaultColor;
          if (['÷', 'x', '-', '+', '='].contains(label)) {
            btnColor = AppColors.royalPlum;
          }
          if (['AC', '⌫', '%'].contains(label)) {
            btnColor = AppColors.blackberryCream.withValues(alpha: 0.7);
          }
          return _buildButton(label, color: btnColor);
        }).toList(),
      ),
    );
  }

  Widget _buildButton(String text, {int flex = 1, required Color color}) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            elevation: 4,
            padding: const EdgeInsets.all(15),
          ),
          onPressed: () {
            context.read<CalculatorProvider>().onBtnClick(text);
          },
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.alabasterGrey,
            ),
          ),
        ),
      ),
    );
  }
}