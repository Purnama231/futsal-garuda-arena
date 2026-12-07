import 'package:flutter/material.dart';

void main() {
  runApp(const FutsalApp());
}

// ======================================================
// TOKEN SISTEM DESAIN - DIPERTAHANKAN DARI LATIHAN 9
// ======================================================

class AppTokens {
  static const primer = Color(0xFF1D4ED8);
  static const teksUtama = Color(0xFF1E2A3A);
  static const teksKedua = Color(0xFF6B7280);
  static const galat = Color(0xFFB91C1C);
  static const sukses = Color(0xFF052E16);
  static const permukaan = Color(0xFFFFFFFF);
  static const latarKartu = Color(0xFFF3F4F6);
  static const informasi = Color(0xFFDBEAFE);

  static const suksesLatar = Color(0xFFDCFCE7);
  static const galatLatar = Color(0xFFFEE2E2);
  static const nonaktif = Color(0xFFD1D5DB);
  static const primerGelap = Color(0xFF1E40AF);

  static const s4 = 4.0;
  static const s8 = 8.0;
  static const s12 = 12.0;
  static const s16 = 16.0;
  static const s24 = 24.0;

  static const targetSentuh = 48.0;
  static const radius8 = 8.0;
  static const radius12 = 12.0;
  static const radius24 = 24.0;
}

// ======================================================
// MODEL DAN DATA TIRUAN DARI LATIHAN 9
// ======================================================

enum SlotStatus { tersedia, dipilih, penuh }

class SlotJam {
  final String jam;
  final SlotStatus status;

  const SlotJam(this.jam, this.status);
}

const List<SlotJam> slotAwal = [
  SlotJam('17.00', SlotStatus.tersedia),
  SlotJam('18.00', SlotStatus.penuh),
  SlotJam('19.00', SlotStatus.penuh),
  SlotJam('20.00', SlotStatus.tersedia),
  SlotJam('21.00', SlotStatus.penuh),
  SlotJam('22.00', SlotStatus.tersedia),
];

class Pesanan {
  final String kode;
  final String penyewa;
  final String lapangan;
  final String jam;
  String status;

  Pesanan({
    required this.kode,
    required this.penyewa,
    required this.lapangan,
    required this.jam,
    required this.status,
  });
}

// Satu sumber data digunakan oleh semua layar.
class DataPemesanan extends ChangeNotifier {
  final List<Pesanan> _pesanan = [
    Pesanan(
      kode: 'GA-101',
      penyewa: 'Fajar',
      lapangan: 'Lapangan 1',
      jam: '19.00',
      status: 'Menunggu DP',
    ),
    Pesanan(
      kode: 'GA-102',
      penyewa: 'Rizky',
      lapangan: 'Lapangan 2',
      jam: '20.00',
      status: 'Terkonfirmasi',
    ),
    Pesanan(
      kode: 'GA-103',
      penyewa: 'Salma',
      lapangan: 'Lapangan 1',
      jam: '21.00',
      status: 'Terkonfirmasi',
    ),
    Pesanan(
      kode: 'GA-104',
      penyewa: 'Dimas',
      lapangan: 'Lapangan 3',
      jam: '19.00',
      status: 'Selesai',
    ),
  ];

  int _nomorPesanan = 105;

  List<Pesanan> get semuaPesanan => List.unmodifiable(_pesanan);

  Pesanan? cariPesanan(String id) {
    for (final item in _pesanan) {
      if (item.kode == id) return item;
    }
    return null;
  }

  void tambahPesanan({required String lapangan, required String jam}) {
    final kodeBaru = 'GA-${_nomorPesanan.toString().padLeft(3, '0')}';
    _nomorPesanan++;

    _pesanan.insert(
      0,
      Pesanan(
        kode: kodeBaru,
        penyewa: 'Fajar',
        lapangan: lapangan,
        jam: jam,
        status: 'Menunggu DP',
      ),
    );

    notifyListeners();
  }

  void ubahStatus(String id) {
    final item = cariPesanan(id);
    if (item == null) return;

    if (item.status == 'Menunggu DP') {
      item.status = 'Terkonfirmasi';
    } else if (item.status == 'Terkonfirmasi') {
      item.status = 'Selesai';
    }

    notifyListeners();
  }

  void batalkanPesanan(String id) {
    final item = cariPesanan(id);
    if (item == null || item.status != 'Menunggu DP') return;

    item.status = 'Dibatalkan';
    notifyListeners();
  }
}

// ======================================================
// KOMPONEN TOMBOL - DARI LATIHAN 9
// ======================================================

class TombolAksi extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool utama;

  const TombolAksi({
    super.key,
    required this.label,
    required this.onPressed,
    this.utama = true,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      enabled: onPressed != null,
      label: label,
      child: SizedBox(
        height: AppTokens.targetSentuh,
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: utama ? AppTokens.primer : AppTokens.permukaan,
            foregroundColor: utama ? AppTokens.permukaan : AppTokens.primer,
            disabledBackgroundColor: AppTokens.nonaktif,
            disabledForegroundColor: AppTokens.teksKedua,
            side: utama ? null : const BorderSide(color: AppTokens.primer),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppTokens.radius12),
            ),
          ),
          child: Text(label),
        ),
      ),
    );
  }
}

// ======================================================
// KOMPONEN CHIP SLOT - DARI LATIHAN 9
// ======================================================

class ChipSlot extends StatelessWidget {
  final SlotJam slot;
  final bool dipilih;
  final VoidCallback? onTap;

  const ChipSlot({
    super.key,
    required this.slot,
    required this.dipilih,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final penuh = slot.status == SlotStatus.penuh;

    // Slot tersedia berwarna hijau, slot penuh berwarna pink.
    // Slot yang dipilih tetap memakai warna informasi agar terlihat berbeda.
    final latar = penuh
        ? AppTokens.galatLatar
        : dipilih
        ? AppTokens.informasi
        : AppTokens.suksesLatar;

    final tulisan = penuh
        ? 'Penuh'
        : dipilih
        ? 'Dipilih'
        : 'Tersedia';

    final warnaTulisan = penuh
        ? AppTokens.galat
        : dipilih
        ? AppTokens.primerGelap
        : AppTokens.sukses;

    return Semantics(
      button: true,
      enabled: !penuh,
      selected: dipilih,
      label: 'Jam ${slot.jam}, $tulisan',
      child: InkWell(
        onTap: penuh ? null : onTap,
        borderRadius: BorderRadius.circular(AppTokens.radius12),
        child: Container(
          constraints: const BoxConstraints(minHeight: AppTokens.targetSentuh),
          padding: const EdgeInsets.all(AppTokens.s8),
          decoration: BoxDecoration(
            color: latar,
            borderRadius: BorderRadius.circular(AppTokens.radius12),
            border: Border.all(
              color: dipilih ? AppTokens.primer : AppTokens.permukaan,
              width: dipilih ? 2 : 1,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                slot.jam,
                style: const TextStyle(
                  color: AppTokens.teksUtama,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                dipilih ? '✓ $tulisan' : tulisan,
                style: TextStyle(color: warnaTulisan),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ======================================================
// APLIKASI UTAMA
// ======================================================

class FutsalApp extends StatefulWidget {
  const FutsalApp({super.key});

  @override
  State<FutsalApp> createState() => _FutsalAppState();
}

class _FutsalAppState extends State<FutsalApp> {
  final DataPemesanan dataPemesanan = DataPemesanan();

  @override
  void dispose() {
    dataPemesanan.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Futsal Garuda Arena',
      theme: ThemeData(
        scaffoldBackgroundColor: AppTokens.permukaan,
        colorScheme: ColorScheme.fromSeed(seedColor: AppTokens.primer),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppTokens.permukaan,
          foregroundColor: AppTokens.teksUtama,
          elevation: 0,
        ),
      ),
      home: HalamanUtama(data: dataPemesanan),
    );
  }
}

// ======================================================
// TAB UTAMA: JADWAL, PESANAN, AKUN
// IndexedStack menjaga state tab ketika berpindah.
// ======================================================

class HalamanUtama extends StatefulWidget {
  final DataPemesanan data;

  const HalamanUtama({super.key, required this.data});

  @override
  State<HalamanUtama> createState() => _HalamanUtamaState();
}

class _HalamanUtamaState extends State<HalamanUtama> {
  int tabAktif = 0;

  Future<void> bukaPembayaran(String lapangan, String jam) async {
    final berhasil = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) =>
            PembayaranDPScreen(data: widget.data, lapangan: lapangan, jam: jam),
      ),
    );

    if (berhasil == true && mounted) {
      setState(() => tabAktif = 1);
    }
  }

  void bukaDetail(String id) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetailPesananScreen(data: widget.data, idPesanan: id),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final halaman = [
      PilihJamScreen(onLanjut: bukaPembayaran),
      PesananSayaScreen(data: widget.data, onPilihPesanan: bukaDetail),
      AkunScreen(data: widget.data),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Futsal Garuda Arena',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: IndexedStack(index: tabAktif, children: halaman),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tabAktif,
        onDestinationSelected: (index) {
          setState(() => tabAktif = index);
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.access_time), label: 'Jadwal'),
          NavigationDestination(
            icon: Icon(Icons.receipt_long),
            label: 'Pesanan',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Akun',
          ),
        ],
      ),
    );
  }
}

// ======================================================
// TAB 1: PILIH JAM
// ======================================================

class PilihJamScreen extends StatefulWidget {
  final void Function(String lapangan, String jam) onLanjut;

  const PilihJamScreen({super.key, required this.onLanjut});

  @override
  State<PilihJamScreen> createState() => _PilihJamScreenState();
}

class _PilihJamScreenState extends State<PilihJamScreen> {
  String? jamTerpilih;
  final String lapangan = 'Lapangan 1';

  void pilihSlot(SlotJam slot) {
    if (slot.status == SlotStatus.penuh) return;
    setState(() => jamTerpilih = slot.jam);
  }

  @override
  Widget build(BuildContext context) {
    final semuaPenuh = slotAwal.every(
      (slot) => slot.status == SlotStatus.penuh,
    );

    return ListView(
      padding: const EdgeInsets.all(AppTokens.s16),
      children: [
        const Text(
          'Pilih Jam',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: AppTokens.teksUtama,
          ),
        ),
        const SizedBox(height: AppTokens.s8),
        const Text(
          'Pilih lapangan dan waktu bermain yang tersedia.',
          style: TextStyle(color: AppTokens.teksKedua),
        ),
        const SizedBox(height: AppTokens.s16),
        Container(
          padding: const EdgeInsets.all(AppTokens.s16),
          decoration: BoxDecoration(
            color: AppTokens.latarKartu,
            borderRadius: BorderRadius.circular(AppTokens.radius12),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Lapangan 1',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppTokens.teksUtama,
                ),
              ),
              SizedBox(height: AppTokens.s8),
              Text('Tanggal: Hari ini'),
              Text('Pilih salah satu jam yang masih kosong.'),
            ],
          ),
        ),
        const SizedBox(height: AppTokens.s16),
        const Text(
          'Daftar Jam',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppTokens.teksUtama,
          ),
        ),
        const SizedBox(height: AppTokens.s12),
        if (semuaPenuh)
          const Padding(
            padding: EdgeInsets.all(AppTokens.s16),
            child: Text(
              'Semua jam sudah penuh, silakan pilih tanggal lain.',
              style: TextStyle(color: AppTokens.galat),
            ),
          )
        else
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: slotAwal.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: AppTokens.s8,
              mainAxisSpacing: AppTokens.s8,
              childAspectRatio: 1.35,
            ),
            itemBuilder: (context, index) {
              final slot = slotAwal[index];
              return ChipSlot(
                slot: slot,
                dipilih: jamTerpilih == slot.jam,
                onTap: () => pilihSlot(slot),
              );
            },
          ),
        const SizedBox(height: AppTokens.s16),
        if (jamTerpilih != null)
          Container(
            padding: const EdgeInsets.all(AppTokens.s12),
            decoration: BoxDecoration(
              color: AppTokens.informasi,
              borderRadius: BorderRadius.circular(AppTokens.radius8),
            ),
            child: Text(
              'Pilihan: $lapangan • $jamTerpilih',
              style: const TextStyle(
                color: AppTokens.teksUtama,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        const SizedBox(height: AppTokens.s16),
        TombolAksi(
          label: 'Lanjut ke Pembayaran',
          onPressed: jamTerpilih == null
              ? null
              : () => widget.onLanjut(lapangan, jamTerpilih!),
        ),
      ],
    );
  }
}

// ======================================================
// STACK: PEMBAYARAN DP
// ======================================================

class PembayaranDPScreen extends StatelessWidget {
  final DataPemesanan data;
  final String lapangan;
  final String jam;

  const PembayaranDPScreen({
    super.key,
    required this.data,
    required this.lapangan,
    required this.jam,
  });

  void prosesPembayaran(BuildContext context) {
    // Pembayaran hanya simulasi, belum terhubung ke layanan pembayaran.
    data.tambahPesanan(lapangan: lapangan, jam: jam);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Simulasi pembayaran DP berhasil.')),
    );
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pembayaran DP')),
      body: ListView(
        padding: const EdgeInsets.all(AppTokens.s16),
        children: [
          const Text(
            'Ringkasan Pesanan',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppTokens.teksUtama,
            ),
          ),
          const SizedBox(height: AppTokens.s16),
          _BarisInfo(label: 'Lapangan', value: lapangan),
          _BarisInfo(label: 'Jam bermain', value: jam),
          _BarisInfo(label: 'Nama penyewa', value: 'Fajar'),
          const SizedBox(height: AppTokens.s16),
          Container(
            padding: const EdgeInsets.all(AppTokens.s16),
            decoration: BoxDecoration(
              color: AppTokens.informasi,
              borderRadius: BorderRadius.circular(AppTokens.radius12),
            ),
            child: const Text(
              'Pembayaran pada aplikasi ini masih berupa simulasi. '
              'Tekan tombol Bayar DP untuk membuat pesanan dengan status Menunggu DP.',
              style: TextStyle(color: AppTokens.teksUtama),
            ),
          ),
          const SizedBox(height: AppTokens.s24),
          TombolAksi(
            label: 'Bayar DP',
            onPressed: () => prosesPembayaran(context),
          ),
        ],
      ),
    );
  }
}

// ======================================================
// TAB 2: PESANAN SAYA
// ======================================================

class PesananSayaScreen extends StatelessWidget {
  final DataPemesanan data;
  final ValueChanged<String> onPilihPesanan;

  const PesananSayaScreen({
    super.key,
    required this.data,
    required this.onPilihPesanan,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: data,
      builder: (context, child) {
        final daftar = data.semuaPesanan;

        if (daftar.isEmpty) {
          return const Center(child: Text('Belum ada pesanan.'));
        }

        return ListView(
          padding: const EdgeInsets.all(AppTokens.s16),
          children: [
            const Text(
              'Pesanan Saya',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppTokens.teksUtama,
              ),
            ),
            const SizedBox(height: AppTokens.s8),
            const Text(
              'Pilih pesanan untuk melihat detail dan statusnya.',
              style: TextStyle(color: AppTokens.teksKedua),
            ),
            const SizedBox(height: AppTokens.s12),
            for (final item in daftar)
              Card(
                color: AppTokens.latarKartu,
                elevation: 0,
                child: ListTile(
                  contentPadding: const EdgeInsets.all(AppTokens.s12),
                  title: Text(
                    '${item.kode} • ${item.lapangan}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppTokens.teksUtama,
                    ),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: AppTokens.s8),
                    child: Text('Jam: ${item.jam}\nStatus: ${item.status}'),
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => onPilihPesanan(item.kode),
                ),
              ),
          ],
        );
      },
    );
  }
}

// ======================================================
// STACK: DETAIL PESANAN
// Detail hanya menerima ID, lalu mengambil data terbaru.
// ======================================================

class DetailPesananScreen extends StatelessWidget {
  final DataPemesanan data;
  final String idPesanan;

  const DetailPesananScreen({
    super.key,
    required this.data,
    required this.idPesanan,
  });

  Future<void> konfirmasiPembatalan(BuildContext context) async {
    final setuju = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Batalkan pesanan?'),
        content: Text('Pesanan $idPesanan akan dibatalkan.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Kembali'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Ya, batalkan'),
          ),
        ],
      ),
    );

    if (setuju == true) {
      data.batalkanPesanan(idPesanan);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Pesanan')),
      body: AnimatedBuilder(
        animation: data,
        builder: (context, child) {
          final item = data.cariPesanan(idPesanan);

          if (item == null) {
            return const Center(child: Text('Pesanan tidak ditemukan.'));
          }

          final bolehDibatalkan = item.status == 'Menunggu DP';

          return ListView(
            padding: const EdgeInsets.all(AppTokens.s16),
            children: [
              Text(
                item.kode,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppTokens.teksUtama,
                ),
              ),
              const SizedBox(height: AppTokens.s16),
              _BarisInfo(label: 'Penyewa', value: item.penyewa),
              _BarisInfo(label: 'Lapangan', value: item.lapangan),
              _BarisInfo(label: 'Jam', value: item.jam),
              _BarisInfo(label: 'Status', value: item.status),
              const SizedBox(height: AppTokens.s24),
              if (bolehDibatalkan)
                TombolAksi(
                  label: 'Batalkan Pesanan',
                  utama: false,
                  onPressed: () => konfirmasiPembatalan(context),
                )
              else
                const Text(
                  'Pesanan ini tidak dapat dibatalkan karena statusnya '
                  'sudah bukan Menunggu DP.',
                  style: TextStyle(color: AppTokens.teksKedua),
                ),
            ],
          );
        },
      ),
    );
  }
}

// ======================================================
// TAB 3: AKUN
// ======================================================

class AkunScreen extends StatelessWidget {
  final DataPemesanan data;

  const AkunScreen({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppTokens.s16),
      children: [
        const Text(
          'Akun',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: AppTokens.teksUtama,
          ),
        ),
        const SizedBox(height: AppTokens.s16),
        Container(
          padding: const EdgeInsets.all(AppTokens.s16),
          decoration: BoxDecoration(
            color: AppTokens.latarKartu,
            borderRadius: BorderRadius.circular(AppTokens.radius12),
          ),
          child: const Row(
            children: [
              CircleAvatar(
                backgroundColor: AppTokens.informasi,
                child: Icon(Icons.person, color: AppTokens.primer),
              ),
              SizedBox(width: AppTokens.s12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Fajar',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppTokens.teksUtama,
                    ),
                  ),
                  Text(
                    'Penyewa Futsal Garuda Arena',
                    style: TextStyle(color: AppTokens.teksKedua),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: AppTokens.s24),
        const Text(
          'Menu Pengelola',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppTokens.teksUtama,
          ),
        ),
        const SizedBox(height: AppTokens.s8),
        TombolAksi(
          label: 'Buka Jadwal Pengelola',
          utama: false,
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => JadwalPengelolaScreen(data: data),
              ),
            );
          },
        ),
      ],
    );
  }
}

// ======================================================
// LAYAR JADWAL PENGELOLA - DARI LATIHAN 9
// ======================================================

class JadwalPengelolaScreen extends StatefulWidget {
  final DataPemesanan data;

  const JadwalPengelolaScreen({super.key, required this.data});

  @override
  State<JadwalPengelolaScreen> createState() => _JadwalPengelolaScreenState();
}

class _JadwalPengelolaScreenState extends State<JadwalPengelolaScreen> {
  String filter = 'Semua';

  Future<void> batalkan(Pesanan item) async {
    final setuju = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Batalkan pesanan?'),
        content: Text('Pesanan ${item.kode} akan dibatalkan.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Kembali'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Batalkan'),
          ),
        ],
      ),
    );

    if (setuju == true) {
      widget.data.batalkanPesanan(item.kode);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Jadwal Pengelola')),
      body: AnimatedBuilder(
        animation: widget.data,
        builder: (context, child) {
          final semua = widget.data.semuaPesanan;
          final hasil = filter == 'Semua'
              ? semua
              : semua.where((item) => item.status == filter).toList();

          return ListView(
            padding: const EdgeInsets.all(AppTokens.s16),
            children: [
              const Text(
                'Manajemen Pesanan',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppTokens.teksUtama,
                ),
              ),
              const SizedBox(height: AppTokens.s12),
              Wrap(
                spacing: AppTokens.s8,
                children: [
                  _FilterChip(
                    label: 'Semua',
                    selected: filter == 'Semua',
                    onSelected: () => setState(() => filter = 'Semua'),
                  ),
                  _FilterChip(
                    label: 'Menunggu DP',
                    selected: filter == 'Menunggu DP',
                    onSelected: () => setState(() => filter = 'Menunggu DP'),
                  ),
                  _FilterChip(
                    label: 'Terkonfirmasi',
                    selected: filter == 'Terkonfirmasi',
                    onSelected: () => setState(() => filter = 'Terkonfirmasi'),
                  ),
                ],
              ),
              const SizedBox(height: AppTokens.s12),
              if (hasil.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(AppTokens.s24),
                  child: Center(
                    child: Text('Tidak ada pesanan pada status ini.'),
                  ),
                )
              else
                for (final item in hasil)
                  Card(
                    color: AppTokens.latarKartu,
                    elevation: 0,
                    child: Padding(
                      padding: const EdgeInsets.all(AppTokens.s16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${item.kode} • ${item.penyewa}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppTokens.teksUtama,
                            ),
                          ),
                          const SizedBox(height: AppTokens.s8),
                          Text('${item.lapangan} • ${item.jam}'),
                          Text('Status: ${item.status}'),
                          const SizedBox(height: AppTokens.s8),
                          Row(
                            children: [
                              Expanded(
                                child: TombolAksi(
                                  label: item.status == 'Menunggu DP'
                                      ? 'Konfirmasi DP'
                                      : item.status == 'Terkonfirmasi'
                                      ? 'Selesaikan'
                                      : 'Status akhir',
                                  onPressed:
                                      item.status == 'Menunggu DP' ||
                                          item.status == 'Terkonfirmasi'
                                      ? () => widget.data.ubahStatus(item.kode)
                                      : null,
                                ),
                              ),
                              if (item.status == 'Menunggu DP') ...[
                                const SizedBox(width: AppTokens.s8),
                                Expanded(
                                  child: TombolAksi(
                                    label: 'Batalkan',
                                    utama: false,
                                    onPressed: () => batalkan(item),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
            ],
          );
        },
      ),
    );
  }
}

// ======================================================
// KOMPONEN BANTUAN
// ======================================================

class _BarisInfo extends StatelessWidget {
  final String label;
  final String value;

  const _BarisInfo({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppTokens.s8),
      padding: const EdgeInsets.all(AppTokens.s12),
      decoration: BoxDecoration(
        color: AppTokens.latarKartu,
        borderRadius: BorderRadius.circular(AppTokens.radius8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: AppTokens.teksKedua)),
          const SizedBox(width: AppTokens.s8),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: AppTokens.teksUtama,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onSelected;

  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onSelected(),
      selectedColor: AppTokens.informasi,
      labelStyle: TextStyle(
        color: selected ? AppTokens.primer : AppTokens.teksUtama,
      ),
    );
  }
}
