import 'dart:async';
import 'package:flutter/material.dart';

import '../widgets/glass_container.dart';
import '../widgets/money_display.dart';
import '../widgets/program_button.dart';
import '../enums/kiosk_state.dart';

class KioskPage extends StatefulWidget {
  const KioskPage({super.key});

  @override
  State<KioskPage> createState() => _KioskPageState();
}

class _KioskPageState extends State<KioskPage> {

  // ======================================================
  // 🔧 DEV MODE
  // true  = simulasi (DEMO / SIDANG)
  // false = REAL HARDWARE (ESP32 / Bill Validator)
  // ======================================================
  final bool isDevMode = true; // ⛔ MATIKAN SAAT HARDWARE AKTIF

  KioskState _state = KioskState.waitingMoney;

  int totalMoney = 0;

  // ======================================================
  // STREAM DARI BILL VALIDATOR
  // ======================================================
  final StreamController<int> billStream = StreamController<int>();

  @override
  void initState() {
    super.initState();

    /// LISTENER UTAMA (TIDAK DIUBAH SAAT PRODUKSI)
    billStream.stream.listen((denomination) {
      setState(() {
        totalMoney += denomination;

        if (_state == KioskState.waitingMoney) {
          _state = KioskState.selectProgram;
        }
      });
    });
  }

  // ======================================================
  // 🔌 DIPANGGIL DARI HARDWARE (ESP32 / SERIAL / BLUETOOTH)
  // ======================================================
  void onBillReceivedFromHardware(int denomination) {
    billStream.add(denomination);
  }

  // ======================================================
  // 🧪 SIMULASI (DEV MODE ONLY)
  // ======================================================
  void _simulateMoneyInput() {
    if (!isDevMode) return;

    onBillReceivedFromHardware(10000); // simulasi pecahan
  }

  @override
  void dispose() {
    billStream.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        // 👇 TAP LAYAR = SIMULASI UANG MASUK
        onTap: isDevMode ? _simulateMoneyInput : null,
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF0F2027),
                Color(0xFF203A43),
                Color(0xFF2C5364),
              ],
            ),
          ),
          child: Center(
            child: GlassContainer(
              child: _buildContent(),
            ),
          ),
        ),
      ),
    );
  }

  // ======================================================
  // UI STATE HANDLER
  // ======================================================
  Widget _buildContent() {
    switch (_state) {
      case KioskState.waitingMoney:
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "Masukkan Uang Donasi",
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 20),
            MoneyDisplay(total: totalMoney),

            if (isDevMode)
              const Padding(
                padding: EdgeInsets.only(top: 16),
                child: Text(
                  "DEV MODE: Tap layar untuk simulasi uang masuk",
                  style: TextStyle(color: Colors.white54, fontSize: 12),
                ),
              ),
          ],
        );

      case KioskState.selectProgram:
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            MoneyDisplay(total: totalMoney),
            const SizedBox(height: 24),
            ProgramButton(title: "Nasi Berkah", onTap: _finishDonation),
            ProgramButton(title: "Renovasi Masjid", onTap: _finishDonation),
            ProgramButton(title: "Kajian Rutin", onTap: _finishDonation),
          ],
        );

      case KioskState.thankYou:
        return const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.favorite, color: Colors.white, size: 52),
            SizedBox(height: 16),
            Text(
              "Terima Kasih 🤍",
              style: TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Text(
              "Semoga menjadi amal jariyah",
              style: TextStyle(color: Colors.white70),
            ),
          ],
        );
    }
  }

  // ======================================================
  // SELESAI DONASI
  // ======================================================
  void _finishDonation() {
    setState(() {
      _state = KioskState.thankYou;
    });

    Future.delayed(const Duration(seconds: 4), () {
      setState(() {
        totalMoney = 0;
        _state = KioskState.waitingMoney;
      });
    });
  }
}
