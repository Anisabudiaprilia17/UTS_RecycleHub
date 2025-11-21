import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/app_providers.dart';

class RiwayatSheet extends ConsumerWidget {
  const RiwayatSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final txList = ref.watch(transactionProvider);

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
      ),
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 18),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          /// Handle bar
          Center(
            child: Container(
              width: 55,
              height: 5,
              margin: const EdgeInsets.only(bottom: 14),
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),

          const Text(
            "Riwayat Setoran",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 14),

          txList.isEmpty
              ? Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    "Belum ada riwayat transaksi",
                    style: TextStyle(fontSize: 15, color: Colors.grey.shade600),
                  ),
                )
              : SizedBox(
                  height: 310, // biar bisa scroll
                  child: ListView.builder(
                    itemCount: txList.length,
                    itemBuilder: (context, index) {
                      final t = txList[index];

                      return Card(
                        elevation: 3,
                        margin: const EdgeInsets.symmetric(vertical: 6),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: ListTile(
                          leading: CircleAvatar(
                            radius: 24,
                            backgroundColor: Colors.green.shade100,
                            child: Text(
                              "${t.beratKg.toStringAsFixed(2)}kg",
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          title: Text(
                            t.jenis,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Text(
                            "${t.waktu.day}/${t.waktu.month}/${t.waktu.year} "
                            "${t.waktu.hour}:${t.waktu.minute.toString().padLeft(2, '0')}",
                          ),
                          trailing: Text(
                            t.id.substring(0, 4),
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),

          const SizedBox(height: 10),
        ],
      ),
    );
  }
}
