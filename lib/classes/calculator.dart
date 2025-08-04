import 'package:hive/hive.dart';

class Calculator {
  static final Calculator _instance = Calculator._internal();
  factory Calculator() => _instance;
  Calculator._internal();
  //conts
  late double conversion;
  late double fraisDouan;
  late double chargeInternePor;

  void getSettings() {
    var box = Hive.box("myBox");
    conversion = box.get("conversion", defaultValue: 150.0);
    fraisDouan = box.get("fraisDouan", defaultValue: 1.23);
    chargeInternePor = box.get("chargeInternePor", defaultValue: 0.03);
  }

  void updateSettings({
    double? newConversion,
    double? newFraisDouan,
    double? newChargeInternePor,
  }) {
    final box = Hive.box("myBox");

    if (newConversion != null) {
      box.put("conversion", newConversion);
    }
    if (newFraisDouan != null) {
      box.put("fraisDouan", newFraisDouan);
    }
    if (newChargeInternePor != null) {
      box.put("chargeInternePor", newChargeInternePor);
    }
  }

  Map<String, double> calculate({totalFacture, qttImportee, pieces}) {
    final Map<String, double> result = {};
    final double coutBoit = totalFacture / qttImportee;
    final double coutBoitApresDouane = conversion * coutBoit * fraisDouan;
    final double chargeInterne = coutBoit * conversion * 0.03;
    final double coutDeRevientFinalParBoit =
        chargeInterne + coutBoitApresDouane;
    result["boite"] = double.parse(
      (coutDeRevientFinalParBoit).toStringAsFixed(4),
    );
    result["unite"] = double.parse(
      (coutDeRevientFinalParBoit / pieces).toStringAsFixed(4),
    );
    return result;
  }
}
