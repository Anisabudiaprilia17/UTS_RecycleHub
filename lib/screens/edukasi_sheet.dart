import 'package:flutter/material.dart';

class EdukasiSheet extends StatelessWidget {
  const EdukasiSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 26),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          /// Handle Bar
          Center(
            child: Container(
              width: 55,
              height: 5,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),

          const Text(
            "Edukasi Sampah",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 14),

          /// Scrollable Content
          SizedBox(
            height: 330,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Section 1
                  const Text(
                    "♻ Kenapa Harus Daur Ulang?",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Daur ulang membantu mengurangi pencemaran, menghemat sumber daya, dan menjaga kebersihan lingkungan. "
                    "Setiap sampah yang kamu pilah dengan benar memberikan dampak besar untuk bumi.",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade700,
                      height: 1.4,
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// Highlight Card
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE8F8EF),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "Jenis Sampah yang Bisa Didaur Ulang",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text("• Plastik — ringkas, mudah dikumpulkan"),
                        Text("• Kardus — bernilai untuk industri kertas"),
                        Text("• Kertas — mudah terurai"),
                        Text("• Kaca — bisa didaur ulang tanpa batas"),
                        Text("• Elektronik — butuh penanganan khusus"),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// Section 3
                  const Text(
                    "Cara Memilah Sampah",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _bullet("Pisahkan sampah organik & anorganik"),
                      _bullet("Gunakan kantong terpisah untuk elektronik"),
                      _bullet("Cuci sampah plastik sebelum disetor"),
                      _bullet(
                        "Keringkan sampah sebelum dimasukkan ke drop point",
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  /// Section 4
                  const Text(
                    "Manfaat Daur Ulang",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _bullet("Mengurangi polusi lingkungan"),
                      _bullet("Menghemat energi & bahan baku"),
                      _bullet("Mengurangi jumlah sampah di TPA"),
                      _bullet("Membantu ekonomi sirkular"),
                    ],
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Custom bullet row
  Widget _bullet(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "•  ",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade700,
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
