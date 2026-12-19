import 'package:flutter/material.dart';

void main() {
  runApp(const FutsalApp());
}

// ===============================
// WARNA DAN DESAIN APLIKASI
// ===============================

class AppColors {
  static const Color primary = Color(0xFF1D4ED8);
  static const Color primaryDark = Color(0xFF1558B0);
  static const Color textMain = Color(0xFF1E2A3A);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color background = Color(0xFFF3F4F6);
  static const Color success = Color(0xFF15803D);
  static const Color warning = Color(0xFFD97706);
  static const Color error = Color(0xFFB91C1C);
  static const Color white = Colors.white;
}

// ===============================
// MODEL DATA PEMESANAN
// ===============================

enum BookingStatus { menungguDP, terkonfirmasi, selesai, dibatalkan }

class Booking {
  final String id;
  final String nama;
  final String lapangan;
  final String jam;
  BookingStatus status;

  Booking({
    required this.id,
    required this.nama,
    required this.lapangan,
    required this.jam,
    required this.status,
  });
}

// ===============================
// APLIKASI UTAMA
// ===============================

class FutsalApp extends StatelessWidget {
  const FutsalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Futsal Garuda Arena',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.white,
          foregroundColor: AppColors.textMain,
          elevation: 0,
        ),
      ),
      home: const MainScreen(),
    );
  }
}

// ===============================
// NAVIGASI DAN DATA UTAMA
// ===============================

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;
  int nomorPemesanan = 105;

  final List<Booking> bookings = [
    Booking(
      id: 'GA-101',
      nama: 'Fajar',
      lapangan: 'Lapangan 1',
      jam: '19.00',
      status: BookingStatus.menungguDP,
    ),
    Booking(
      id: 'GA-102',
      nama: 'Rizky',
      lapangan: 'Lapangan 2',
      jam: '20.00',
      status: BookingStatus.terkonfirmasi,
    ),
    Booking(
      id: 'GA-103',
      nama: 'Salma',
      lapangan: 'Lapangan 1',
      jam: '21.00',
      status: BookingStatus.terkonfirmasi,
    ),
    Booking(
      id: 'GA-104',
      nama: 'Dimas',
      lapangan: 'Lapangan 3',
      jam: '19.00',
      status: BookingStatus.selesai,
    ),
  ];

  void tambahPemesanan(String jam) {
    setState(() {
      bookings.add(
        Booking(
          id: 'GA-${nomorPemesanan}',
          nama: 'Pelanggan Baru',
          lapangan: 'Lapangan 1',
          jam: jam,
          status: BookingStatus.menungguDP,
        ),
      );

      nomorPemesanan++;
      selectedIndex = 1;
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Pemesanan berhasil dibuat.')));
  }

  void ubahStatus(Booking booking, BookingStatus status) {
    setState(() {
      booking.status = status;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: selectedIndex,
        children: [
          PilihJamScreen(onBooking: tambahPemesanan),
          JadwalPengelolaScreen(
            bookings: bookings,
            onStatusChanged: ubahStatus,
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.access_time),
            label: 'Pilih Jam',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month),
            label: 'Pengelola',
          ),
        ],
      ),
    );
  }
}

// ===============================
// TOMBOL UTAMA
// ===============================

class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final IconData? icon;

  const PrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon ?? Icons.check),
        label: Text(
          text,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          disabledBackgroundColor: Colors.grey.shade300,
          disabledForegroundColor: Colors.grey.shade600,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}

// ===============================
// KOMPONEN KARTU
// ===============================

class SectionCard extends StatelessWidget {
  final Widget child;

  const SectionCard({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 1,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(padding: const EdgeInsets.all(16), child: child),
    );
  }
}

// ===============================
// STATUS PEMESANAN
// ===============================

String statusText(BookingStatus status) {
  switch (status) {
    case BookingStatus.menungguDP:
      return 'Menunggu DP';
    case BookingStatus.terkonfirmasi:
      return 'Terkonfirmasi';
    case BookingStatus.selesai:
      return 'Selesai';
    case BookingStatus.dibatalkan:
      return 'Dibatalkan';
  }
}

Color statusColor(BookingStatus status) {
  switch (status) {
    case BookingStatus.menungguDP:
      return AppColors.warning;
    case BookingStatus.terkonfirmasi:
      return AppColors.primary;
    case BookingStatus.selesai:
      return AppColors.success;
    case BookingStatus.dibatalkan:
      return AppColors.error;
  }
}

// ===============================
// HALAMAN PILIH JAM
// ===============================

class PilihJamScreen extends StatefulWidget {
  final Function(String) onBooking;

  const PilihJamScreen({super.key, required this.onBooking});

  @override
  State<PilihJamScreen> createState() => _PilihJamScreenState();
}

class _PilihJamScreenState extends State<PilihJamScreen> {
  String? selectedSlot;

  final List<String> jamTersedia = [
    '17.00',
    '18.00',
    '19.00',
    '20.00',
    '21.00',
    '22.00',
  ];

  final Set<String> jamPenuh = {'18.00', '19.00', '21.00'};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Futsal Garuda Arena',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Pilih Jam Lapangan',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: AppColors.textMain,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Pilih jadwal bermain yang tersedia.',
            style: TextStyle(color: AppColors.textSecondary),
          ),

          const SizedBox(height: 20),

          SectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.sports_soccer, color: AppColors.primary),
                    SizedBox(width: 8),
                    Text(
                      'Lapangan 1',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                const Text(
                  'Senin, 30 November 2026',
                  style: TextStyle(color: AppColors.textSecondary),
                ),

                const SizedBox(height: 20),

                const Text(
                  'Pilih waktu bermain:',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),

                const SizedBox(height: 14),

                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: jamTersedia.map((jam) {
                    final bool penuh = jamPenuh.contains(jam);
                    final bool dipilih = selectedSlot == jam;

                    return Semantics(
                      button: true,
                      selected: dipilih,
                      label:
                          '$jam, ${penuh
                              ? "Penuh"
                              : dipilih
                              ? "Dipilih"
                              : "Tersedia"}',
                      child: InkWell(
                        borderRadius: BorderRadius.circular(10),
                        onTap: penuh
                            ? null
                            : () {
                                setState(() {
                                  selectedSlot = jam;
                                });
                              },
                        child: Container(
                          width: 95,
                          padding: const EdgeInsets.symmetric(
                            vertical: 14,
                            horizontal: 8,
                          ),
                          decoration: BoxDecoration(
                            color: penuh
                                ? const Color(0xFFFCE7F3)
                                : dipilih
                                ? AppColors.primary
                                : const Color(0xFFDCFCE7),
                            border: Border.all(
                              color: penuh
                                  ? const Color(0xFFF9A8D4)
                                  : dipilih
                                  ? AppColors.primary
                                  : AppColors.success,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Column(
                            children: [
                              Text(
                                jam,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: penuh
                                      ? const Color(0xFF9D174D)
                                      : dipilih
                                      ? Colors.white
                                      : AppColors.primary,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                penuh
                                    ? 'Penuh'
                                    : dipilih
                                    ? 'Dipilih'
                                    : 'Tersedia',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: penuh
                                      ? const Color(0xFF9D174D)
                                      : dipilih
                                      ? Colors.white
                                      : AppColors.success,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),

                const SizedBox(height: 20),

                PrimaryButton(
                  text: 'Pesan Sekarang',
                  icon: Icons.calendar_month,
                  onPressed: selectedSlot == null
                      ? null
                      : () {
                          final jam = selectedSlot!;
                          widget.onBooking(jam);
                          setState(() {
                            jamPenuh.add(jam);
                            selectedSlot = null;
                          });
                        },
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          const SectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Keterangan Jadwal',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                SizedBox(height: 12),
                Row(
                  children: [
                    Icon(Icons.circle, color: const Color(0xFFDCFCE7), size: 12),
                    SizedBox(width: 8),
                    Text('Hijau: Tersedia'),
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.circle, color: const Color(0xFFF9A8D4), size: 12),
                    SizedBox(width: 8),
                    Text('Merah muda: Penuh'),
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.circle, color: AppColors.primary, size: 12),
                    SizedBox(width: 8),
                    Text('Biru: Jam dipilih'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ===============================
// HALAMAN JADWAL PENGELOLA
// ===============================

class JadwalPengelolaScreen extends StatelessWidget {
  final List<Booking> bookings;
  final Function(Booking, BookingStatus) onStatusChanged;

  const JadwalPengelolaScreen({
    super.key,
    required this.bookings,
    required this.onStatusChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Jadwal Pengelola',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: bookings.isEmpty
          ? const EmptyState()
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const Text(
                  'Daftar Pemesanan',
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textMain,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  'Kelola pemesanan lapangan futsal.',
                  style: TextStyle(color: AppColors.textSecondary),
                ),

                const SizedBox(height: 20),

                ...bookings.map(
                  (booking) => Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: BookingCard(
                      booking: booking,
                      onStatusChanged: onStatusChanged,
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}

// ===============================
// KARTU DATA PEMESANAN
// ===============================

class BookingCard extends StatelessWidget {
  final Booking booking;
  final Function(Booking, BookingStatus) onStatusChanged;

  const BookingCard({
    super.key,
    required this.booking,
    required this.onStatusChanged,
  });

  @override
  Widget build(BuildContext context) {
    final status = booking.status;

    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                booking.id,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: statusColor(status).withOpacity(0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  statusText(status),
                  style: TextStyle(
                    color: statusColor(status),
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),

          const Divider(height: 24),

          InfoRow(icon: Icons.person, label: 'Nama', value: booking.nama),

          InfoRow(
            icon: Icons.sports_soccer,
            label: 'Lapangan',
            value: booking.lapangan,
          ),

          InfoRow(icon: Icons.access_time, label: 'Jam', value: booking.jam),

          const SizedBox(height: 14),

          if (status == BookingStatus.menungguDP) ...[
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      onStatusChanged(booking, BookingStatus.dibatalkan);
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.error,
                    ),
                    child: const Text('Batalkan'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      onStatusChanged(booking, BookingStatus.terkonfirmasi);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Konfirmasi'),
                  ),
                ),
              ],
            ),
          ],

          if (status == BookingStatus.terkonfirmasi)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  onStatusChanged(booking, BookingStatus.selesai);
                },
                icon: const Icon(Icons.check_circle),
                label: const Text('Tandai Selesai'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.success,
                  foregroundColor: Colors.white,
                ),
              ),
            ),

          if (status == BookingStatus.selesai ||
              status == BookingStatus.dibatalkan)
            Text(
              status == BookingStatus.selesai
                  ? 'Pemesanan telah selesai.'
                  : 'Pemesanan telah dibatalkan.',
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontStyle: FontStyle.italic,
              ),
            ),
        ],
      ),
    );
  }
}

// ===============================
// KOMPONEN INFORMASI PEMESANAN
// ===============================

class InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const InfoRow({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Icon(icon, size: 19, color: AppColors.textSecondary),
          const SizedBox(width: 10),
          SizedBox(
            width: 75,
            child: Text(
              label,
              style: const TextStyle(color: AppColors.textSecondary),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: AppColors.textMain,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ===============================
// KONDISI DATA KOSONG
// ===============================

class EmptyState extends StatelessWidget {
  const EmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.calendar_today, size: 65, color: Colors.grey.shade400),
            const SizedBox(height: 16),
            const Text(
              'Belum Ada Pemesanan',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textMain,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Data pemesanan akan ditampilkan di sini.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}
