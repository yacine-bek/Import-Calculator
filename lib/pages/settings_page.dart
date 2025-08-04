import 'package:flutter/material.dart';
import 'package:calc_benifice/classes/calculator.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  final Calculator calculator = Calculator(); // single instance

  late final TextEditingController _conversionController;
  late final TextEditingController _fraisDouaneController;
  late final TextEditingController _chargeInterneController;

  @override
  void initState() {
    super.initState();
    _conversionController = TextEditingController(
      text: calculator.conversion.toString(),
    );
    _fraisDouaneController = TextEditingController(
      text: calculator.fraisDouan.toString(),
    );
    _chargeInterneController = TextEditingController(
      text: calculator.chargeInternePor.toString(),
    );
  }

  @override
  void dispose() {
    _conversionController.dispose();
    _fraisDouaneController.dispose();
    _chargeInterneController.dispose();
    super.dispose();
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        backgroundColor: Color(0xFFdc1d2f),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      ),
    );
  }

  void _updateSettings() {
    final chargeText = _chargeInterneController.text.trim();
    final conversionText = _conversionController.text.trim();
    final douaneText = _fraisDouaneController.text.trim();

    if (chargeText.isEmpty || conversionText.isEmpty || douaneText.isEmpty) {
      _showSnackBar("Please fill in all fields.");
      return;
    }

    try {
      final charge = double.parse(chargeText);
      final conversion = double.parse(conversionText);
      final douane = double.parse(douaneText);

      calculator.updateSettings(
        newChargeInternePor: charge,
        newConversion: conversion,
        newFraisDouan: douane,
      );

      _showSnackBar("Settings updated successfully.");
    } catch (_) {
      _showSnackBar("Invalid input. Only numeric values allowed.");
    }
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String prefixText,
    String? suffixText,
    String? hint,
  }) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SizedBox(
        width: MediaQuery.sizeOf(context).width * 0.9,
        child: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            prefixIcon: Padding(
              padding: const EdgeInsets.only(left: 16, right: 8),
              child: Text(
                prefixText,
                style: TextStyle(color: Colors.black, fontSize: 16),
              ),
            ),
            prefixIconConstraints: BoxConstraints(minWidth: 0, minHeight: 0),
            suffixIcon: suffixText != null
                ? Padding(
                    padding: const EdgeInsets.only(left: 8, right: 16),
                    child: Text(
                      suffixText,
                      style: TextStyle(color: Colors.black, fontSize: 16),
                    ),
                  )
                : null,
            suffixIconConstraints: BoxConstraints(minWidth: 0, minHeight: 0),
            hintText: hint,
            hintStyle: TextStyle(color: Colors.grey),
            filled: true,
            fillColor: Colors.grey[200],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none,
            ),
            contentPadding: EdgeInsets.symmetric(vertical: 14),
          ),
          style: TextStyle(fontSize: 16),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: Colors.black,
        title: Text("Settings", style: TextStyle(color: Colors.white)),
      ),
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 25),
            _buildInputField(
              controller: _conversionController,
              prefixText: "1€ =",
              suffixText: "DA",
              hint: "Taux de conversion",
            ),
            _buildInputField(
              controller: _fraisDouaneController,
              prefixText: "Frais Douane :",
              suffixText: "%",
            ),
            _buildInputField(
              controller: _chargeInterneController,
              prefixText: "Charge interne :",
              suffixText: "%",
            ),
            SizedBox(height: 50),
            GestureDetector(
              onTap: _updateSettings,
              child: Container(
                width: MediaQuery.sizeOf(context).width * 0.8,
                height: 50,
                decoration: BoxDecoration(
                  color: Color(0xFFdc1d2f),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Center(
                  child: Text(
                    "Update Settings",
                    style: TextStyle(color: Colors.white, fontSize: 24),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
