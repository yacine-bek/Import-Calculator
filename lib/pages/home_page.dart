import 'package:calc_benifice/classes/calculator.dart';
import 'package:calc_benifice/pages/settings_page.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? selectedNumber = "10";
  final TextEditingController _totalFactureController = TextEditingController();
  final TextEditingController _quantityController = TextEditingController();

  Map<String, double>? result;

  Widget button({required String text}) {
    final bool isSelected = selectedNumber == text;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedNumber = text;
        });
      },
      child: Container(
        width: 100,
        height: 50,
        decoration: BoxDecoration(
          color: isSelected ? Color(0xFFdc1d2f) : Colors.black,
          borderRadius: BorderRadius.circular(5),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(fontSize: 24, color: Colors.white),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      bottomNavigationBar: Container(
        height: 200,
        width: MediaQuery.sizeOf(context).width,
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(25),
            topLeft: Radius.circular(25),
          ),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: Text(
                "Result",
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                decoration: BoxDecoration(
                  color: Color(0xFFdc1d2f),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "Coût Final Boîte : ${result != null ? result!["boite"] : "0.0"} DA",
                    style: TextStyle(color: Colors.white, fontSize: 22),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                decoration: BoxDecoration(
                  color: Color(0xFFdc1d2f),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "CUF : ${result != null ? result!["unite"] : "0.0"} DA",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text("Import Calculator", style: TextStyle(color: Colors.white)),
        actions: [
          IconButton(
            onPressed: () {
              Calculator().getSettings();
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => SettingsPage()),
              );
            },
            icon: Icon(Icons.settings, size: 40, color: Colors.white),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Text("Pieces", style: TextStyle(fontSize: 24)),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  button(text: "10"),
                  button(text: "20"),
                  button(text: "50"),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  button(text: "100"),
                  button(text: "200"),
                  button(text: "500"),
                ],
              ),
            ),
            Divider(),
            Text(
              "Totale Facture",
              textAlign: TextAlign.left,
              style: TextStyle(fontSize: 24),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 16, left: 16, bottom: 16),
              child: SizedBox(
                width: 300,
                child: TextField(
                  keyboardType: TextInputType.number,
                  controller: _totalFactureController,
                  decoration: InputDecoration(
                    suffix: Text("€"),
                    hintText: 'Total facture',
                    hintStyle: TextStyle(color: Colors.grey),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: Colors.grey[200],
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                  ),
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
            Text(
              "Quantité importée",
              textAlign: TextAlign.left,
              style: TextStyle(fontSize: 24),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 16, left: 16, bottom: 16),
              child: SizedBox(
                width: 300,
                child: TextField(
                  keyboardType: TextInputType.number,
                  controller: _quantityController,
                  decoration: InputDecoration(
                    suffix: Text("boîtes"),
                    hintText: 'Quantité importée',
                    hintStyle: TextStyle(color: Colors.grey),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: Colors.grey[200],
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                  ),
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                final totalFactureText = _totalFactureController.text;
                final quantityText = _quantityController.text;

                if (selectedNumber == null ||
                    totalFactureText.isEmpty ||
                    quantityText.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Center(
                        child: Text(
                          "Please fill in all fields.",
                          style: TextStyle(fontSize: 16, color: Colors.white),
                        ),
                      ),
                      behavior: SnackBarBehavior.floating,
                      backgroundColor: Color(0xFFdc1d2f),
                      margin: EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      duration: Duration(seconds: 3),
                    ),
                  );
                  return;
                }

                try {
                  final double totalFacture = double.parse(totalFactureText);
                  final double quantity = double.parse(quantityText);
                  final double pieces = double.parse(selectedNumber!);

                  setState(() {
                    result = Calculator().calculate(
                      pieces: pieces,
                      qttImportee: quantity,
                      totalFacture: totalFacture,
                    );
                  });
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        "Invalid input. Please enter valid numbers.",
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                      behavior: SnackBarBehavior.floating,
                      backgroundColor: Color(0xFFdc1d2f),
                      margin: EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      duration: Duration(seconds: 3),
                    ),
                  );
                }
              },

              child: Container(
                width: 250,
                height: 75,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Center(
                  child: Text(
                    "Calculate",
                    style: TextStyle(color: Colors.white, fontSize: 28),
                  ),
                ),
              ),
            ),
            SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
