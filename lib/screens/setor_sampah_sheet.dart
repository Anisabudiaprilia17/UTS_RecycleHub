import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/sampah_transaction.dart';
import '../providers/app_providers.dart';

class SetorSampahSheet extends ConsumerStatefulWidget {
  const SetorSampahSheet({super.key});

  @override
  ConsumerState<SetorSampahSheet> createState() => _SetorSampahSheetState();
}

class _SetorSampahSheetState extends ConsumerState<SetorSampahSheet> {
  String _jenis = "Plastik";
  int _jumlahItem = 1;

  // ======================= PERHITUNGAN =========================

  double _estimateWeight() {
    switch (_jenis) {
      case "Plastik":
        return _jumlahItem * 0.02;
      case "Kertas":
        return _jumlahItem * 0.18;
      case "Kardus":
        return _jumlahItem * 0.2;
      case "Kaca":
        return _jumlahItem * 0.25;
      case "Elektronik":
        return _jumlahItem * 0.5;
      default:
        return _jumlahItem * 0.1;
    }
  }

  int _estimateCoin(double berat) {
    return (berat * 120).round();
  }

  // ======================= SUBMIT =============================

  void _submit() {
    final berat = _estimateWeight();
    final coin = _estimateCoin(berat);

    final tx = SampahTransaction(
      id: UniqueKey().toString(),
      jenis: _jenis,
      beratKg: double.parse(berat.toStringAsFixed(2)),
      waktu: DateTime.now(),
      coin: coin,
    );

    ref.read(transactionProvider.notifier).add(tx);
    ref.read(saldoProvider.notifier).addSaldo(coin);

    Navigator.pop(context);

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("Berhasil! +$coin koin")));
  }

  @override
  Widget build(BuildContext context) {
    final estBerat = _estimateWeight();
    final estCoin = _estimateCoin(estBerat);

    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            "Setor Sampah",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
          ),

          const SizedBox(height: 16),

          // ======================= JENIS SAMPAH =======================
          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "Jenis Sampah",
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 10),

          Wrap(
            spacing: 8,
            children: ["Plastik", "Kertas", "Kardus", "Kaca", "Elektronik"]
                .map(
                  (j) => ChoiceChip(
                    label: Text(j),
                    selected: _jenis == j,
                    onSelected: (_) => setState(() => _jenis = j),
                  ),
                )
                .toList(),
          ),

          const SizedBox(height: 22),

          // ======================= JUMLAH ITEM =======================
          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "Jumlah Item",
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
          ),

          const SizedBox(height: 6),

          Row(
            children: [
              IconButton(
                onPressed: () {
                  if (_jumlahItem > 1) setState(() => _jumlahItem--);
                },
                icon: const Icon(Icons.remove_circle_outline, size: 30),
              ),
              Text("$_jumlahItem", style: const TextStyle(fontSize: 20)),
              IconButton(
                onPressed: () => setState(() => _jumlahItem++),
                icon: const Icon(Icons.add_circle_outline, size: 30),
              ),
            ],
          ),

          const SizedBox(height: 22),

          // ======================= ESTIMASI =======================
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFF4FFFA),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.green.shade200),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // BERAT
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Estimasi Berat",
                      style: TextStyle(color: Colors.black54),
                    ),
                    Text(
                      "${estBerat.toStringAsFixed(2)} kg",
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                // COIN
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Text(
                      "Estimasi Koin",
                      style: TextStyle(color: Colors.black54),
                    ),
                    Text(
                      "+$estCoin",
                      style: const TextStyle(
                        fontSize: 18,
                        color: Color(0xFF009B72),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // ======================= TOMBOL =======================
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _submit,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2E7D32),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text(
                "Konfirmasi",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
              ),
            ),
          ),

          const SizedBox(height: 6),
        ],
      ),
    );
  }
}
