import 'dart:async';
import 'package:flutter/material.dart';

class BillValidatorPage extends StatefulWidget {
  final void Function(int totalAmount)? onMoneyUpdated;

  const BillValidatorPage({
    super.key,
    this.onMoneyUpdated,
  });

  @override
  State<BillValidatorPage> createState() => _BillValidatorPageState();
}

class _BillValidatorPageState extends State<BillValidatorPage> {
  final StreamController<int> billStream = StreamController<int>();
  final List<int> receivedBills = [];
  int totalAmount = 0;

  @override
  void initState() {
    super.initState();

    billStream.stream.listen((denomination) {
      setState(() {
        receivedBills.add(denomination);
        totalAmount += denomination;
      });

      /// 🔥 KIRIM TOTAL KE KIOSK UI
      widget.onMoneyUpdated?.call(totalAmount);
    });
  }

  /// DIPANGGIL DARI HARDWARE
  void onBillReceivedFromHardware(int denomination) {
    billStream.add(denomination);
  }

  @override
  void dispose() {
    billStream.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    /// 🔕 UI INI OPSIONAL
    /// boleh dipakai debugging / admin mode
    return const SizedBox.shrink();
  }
}
