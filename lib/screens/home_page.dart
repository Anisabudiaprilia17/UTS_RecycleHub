import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Providers
import '../providers/app_providers.dart';

// Widgets
import '../widgets/coin_box.dart';
import '../widgets/gredz_grid_item.dart';
import '../widgets/small_info_card.dart';

// Sheets
import 'setor_sampah_sheet.dart';
import 'drop_point_sheet.dart';
import 'edukasi_sheet.dart';
import 'riwayat_sheet.dart';

class HomeOnePage extends ConsumerStatefulWidget {
  const HomeOnePage({super.key});

  @override
  ConsumerState<HomeOnePage> createState() => _HomeOnePageState();
}

class _HomeOnePageState extends ConsumerState<HomeOnePage> {
  final Color gredzMint = const Color(0xFFC8F3E1);
  final Color gredzMintDark = const Color(0xFFA1E9D1);
  final Color gredzPrimary = const Color(0xFF0E9F6E);
  final Color textDark = const Color(0xFF2D2D2D);

  @override
  Widget build(BuildContext context) {
    final saldo = ref.watch(saldoProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // ---------------- HEADER -----------------
            SliverToBoxAdapter(
              child: Container(
                decoration: BoxDecoration(
                  color: gredzMint,
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(22),
                    bottomRight: Radius.circular(22),
                  ),
                ),
                padding: const EdgeInsets.fromLTRB(20, 26, 20, 26),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.recycling_rounded,
                          size: 42,
                          color: gredzPrimary,
                        ),
                        const SizedBox(width: 10),
                        Text(
                          "RecycleHub",
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w900,
                            color: gredzPrimary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 26),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 24,
                              backgroundColor: Colors.white,
                              child: const Icon(
                                Icons.person,
                                size: 30,
                                color: Colors.black54,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Hello!",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: textDark,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  "Anisa Budi Aprilia",
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w900,
                                    color: textDark,
                                  ),
                                ),
                                Text(
                                  "Jaga Lingkunganmu dengan Daur ulang sampahmu!",
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: const Color.fromARGB(
                                      255,
                                      118,
                                      117,
                                      117,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            IconButton(
                              icon: Icon(
                                Icons.notifications_none,
                                size: 26,
                                color: textDark,
                              ),
                              onPressed: () {},
                            ),
                            IconButton(
                              icon: Icon(
                                Icons.settings_outlined,
                                size: 26,
                                color: textDark,
                              ),
                              onPressed: () {},
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    CoinBox(saldo: saldo),
                  ],
                ),
              ),
            ),

            // ---------------- GRID MENU -----------------
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 18, 16, 0),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: 4,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 1.05,
                  ),
                  itemBuilder: (context, index) {
                    final items = [
                      {
                        "title": "Setor Sampah",
                        "icon": Icons.upload_rounded,
                        "color": gredzPrimary,
                        "tag": "setor",
                        "onTap": () => _openSetorSheet(context),
                      },
                      {
                        "title": "Drop Point",
                        "icon": Icons.location_on_rounded,
                        "color": Colors.blue,
                        "tag": "drop",
                        "onTap": () => _openDropPointSheet(context),
                      },
                      {
                        "title": "Riwayat",
                        "icon": Icons.history_rounded,
                        "color": Colors.orange,
                        "tag": "riwayat",
                        "onTap": () => _openRiwayatSheet(context),
                      },
                      {
                        "title": "Edukasi",
                        "icon": Icons.menu_book_rounded,
                        "color": Colors.teal,
                        "tag": "edukasi",
                        "onTap": () => _openEdukasiSheet(context),
                      },
                    ];

                    final item = items[index];

                    return Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: gredzMintDark, width: 2),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: GredzGridItem(
                        title: item["title"] as String,
                        icon: item["icon"] as IconData,
                        color: item["color"] as Color,
                        heroTag: item["tag"] as String,
                        onTap: item["onTap"] as VoidCallback,
                      ),
                    );
                  },
                ),
              ),
            ),

            // ---------------- JENIS SAMPAH -----------------
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 26, 20, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Jenis Sampah",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: textDark,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const SizedBox(height: 150, child: _JenisSampahList()),
                  ],
                ),
              ),
            ),

            // ---------------- ARTIKEL EDUKASI -----------------
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 28, 20, 40),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Artikel",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF2D2D2D),
                      ),
                    ),
                    SizedBox(height: 12),
                    _ArtikelList(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- SHEET OPENERS -----------------
  void _openSetorSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => const SetorSampahSheet(),
    );
  }

  void _openDropPointSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => const DropPointSheet(),
    );
  }

  void _openEdukasiSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => const EdukasiSheet(),
    );
  }

  void _openRiwayatSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => const RiwayatSheet(),
    );
  }
}

// ---------------- JENIS SAMPAH -----------------
class _JenisSampahList extends StatelessWidget {
  const _JenisSampahList();

  @override
  Widget build(BuildContext context) {
    return ListView(
      scrollDirection: Axis.horizontal,
      children: const [
        SmallInfoCard(
          title: "Plastik",
          subtitle: "Ringan & mudah dikumpulkan",
          icon: Icons.recycling,
        ),
        SizedBox(width: 14),
        SmallInfoCard(
          title: "Kardus",
          subtitle: "Cocok untuk daur ulang",
          icon: Icons.inventory_2,
        ),
        SizedBox(width: 14),
        SmallInfoCard(
          title: "Kertas",
          subtitle: "Mudah terurai",
          icon: Icons.article,
        ),
        SizedBox(width: 14),
        SmallInfoCard(
          title: "Kaca",
          subtitle: "Nilai tukar tinggi",
          icon: Icons.wine_bar,
        ),
        SizedBox(width: 14),
        SmallInfoCard(
          title: "Elektronik",
          subtitle: "Butuh penanganan khusus",
          icon: Icons.electrical_services,
        ),
      ],
    );
  }
}

// ---------------- ARTIKEL LIST -----------------
class _ArtikelList extends StatelessWidget {
  const _ArtikelList();

  @override
  Widget build(BuildContext context) {
    final artikelData = [
      {
        "title": "Sampah Plastik di Laut",
        "subtitle":
            "Tidak mendaur ulang plastik menyebabkan pencemaran laut dan mengancam kehidupan hewan laut.",
        "image": "assets/images/sampahlaut.jpg",
      },
      {
        "title": "Kehilangan Sumber Daya Alam",
        "subtitle":
            "Bahan yang bisa didaur ulang seperti kertas dan logam terbuang percuma, menguras sumber daya alam.",
        "image": "assets/images/sumberdaya.jpeg",
      },
      {
        "title": "Polusi Tanah & Air",
        "subtitle":
            "Sampah organik dan bahan kimia yang tidak diolah dapat mencemari tanah dan air bersih.",
        "image": "assets/images/polusitanah.jpg",
      },
    ];

    return SizedBox(
      height: 120,
      child: PageView.builder(
        controller: PageController(viewportFraction: 0.7),
        itemCount: artikelData.length,
        itemBuilder: (context, index) {
          final artikel = artikelData[index];
          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin: const EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.grey[300],
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
              image: DecorationImage(
                image: AssetImage(artikel["image"]!),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  Colors.black.withOpacity(0.3),
                  BlendMode.darken,
                ),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    artikel["title"]!,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    artikel["subtitle"]!,
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.white70, fontSize: 10),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
