import 'package:flutter/material.dart';

class DropPointSheet extends StatelessWidget {
  const DropPointSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> dropPoints = [
      {
        "nama": "Bank Sampah Hijau Berseri",
        "alamat": "Jl. Melati No. 27",
        "jarak": "0.8 km",
        "icon": Icons.location_on_rounded,
      },
      {
        "nama": "Bank Sampah Kota Mandiri",
        "alamat": "Jl. Kenanga No. 19",
        "jarak": "1.4 km",
        "icon": Icons.fmd_good_rounded,
      },
      {
        "nama": "Bank Sampah Sejahtera",
        "alamat": "Jl. Flamboyan No. 03",
        "jarak": "2.1 km",
        "icon": Icons.pin_drop_rounded,
      },
    ];

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          /// Handle bar
          Container(
            width: 55,
            height: 5,
            margin: const EdgeInsets.only(bottom: 14),
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(12),
            ),
          ),

          const Text(
            "Drop Point Terdekat",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 18),

          /// LIST DROPPOINT
          ...dropPoints.map((dp) => _buildDropPointCard(context, dp)),

          const SizedBox(height: 12),
        ],
      ),
    );
  }

  /// CARD DROP POINT
  Widget _buildDropPointCard(BuildContext context, Map dp) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 10,
        ),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.green.shade100,
          ),
          child: Icon(dp["icon"], size: 30, color: Colors.green.shade800),
        ),

        title: Text(
          dp["nama"],
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
        ),

        subtitle: Text(
          "${dp["alamat"]}\nJarak: ${dp["jarak"]}",
          style: const TextStyle(fontSize: 12),
        ),

        trailing: IconButton(
          icon: const Icon(Icons.arrow_forward_ios_rounded, size: 18),
          onPressed: () {
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Navigasi ke ${dp["nama"]}")),
            );
          },
        ),
      ),
    );
  }
}
