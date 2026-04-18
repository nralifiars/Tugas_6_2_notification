import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

final FlutterLocalNotificationsPlugin pluginNotifikasi =
    FlutterLocalNotificationsPlugin();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  const AndroidInitializationSettings pengaturanAndroid =
      AndroidInitializationSettings('@mipmap/ic_launcher');

  const DarwinInitializationSettings pengaturanIOS =
      DarwinInitializationSettings(
    requestAlertPermission: true,
    requestBadgePermission: true,
    requestSoundPermission: true,
  );

  const InitializationSettings pengaturanInisialisasi = InitializationSettings(
    android: pengaturanAndroid,
    iOS: pengaturanIOS,
  );

  await pluginNotifikasi.initialize(
    settings: pengaturanInisialisasi,
  );

  runApp(const AplikasiNotifikasi());
}

class AplikasiNotifikasi extends StatelessWidget {
  const AplikasiNotifikasi({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tugas 6.2 - Local Notification',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
      ),
      home: const HalamanNotifikasi(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HalamanNotifikasi extends StatefulWidget {
  const HalamanNotifikasi({super.key});

  @override
  State<HalamanNotifikasi> createState() => _HalamanNotifikasiState();
}

class _HalamanNotifikasiState extends State<HalamanNotifikasi> {
  String _waktuTerakhir = '-';
  bool _tampilkanBanner = false;
  String _pesanBanner = '';

  final List<Map<String, String>> _riwayatNotifikasi = [];

  Future<void> _kirimNotifikasi() async {
    final sekarang = DateTime.now();
    final formatWaktu =
        '${sekarang.hour.toString().padLeft(2, '0')}:'
        '${sekarang.minute.toString().padLeft(2, '0')}:'
        '${sekarang.second.toString().padLeft(2, '0')}';

    final pesanNotifikasi = 'Anda menekan tombol pada waktu $formatWaktu';

    const AndroidNotificationDetails detailAndroid =
        AndroidNotificationDetails(
      'kanal_notifikasi_lokal',
      'Notifikasi Lokal',
      channelDescription: 'Kanal untuk notifikasi lokal tugas APB',
      importance: Importance.max,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
    );

    const DarwinNotificationDetails detailIOS = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const NotificationDetails detailNotifikasi = NotificationDetails(
      android: detailAndroid,
      iOS: detailIOS,
    );

    await pluginNotifikasi.show(
      id: _riwayatNotifikasi.length,
      title: 'Notifikasi Lokal',
      body: pesanNotifikasi,
      notificationDetails: detailNotifikasi,
    );

    setState(() {
      _waktuTerakhir = formatWaktu;
      _tampilkanBanner = true;
      _pesanBanner = pesanNotifikasi;
      _riwayatNotifikasi.insert(0, {
        'waktu': formatWaktu,
        'pesan': pesanNotifikasi,
      });
    });

    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) {
        setState(() {
          _tampilkanBanner = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5FA),
      appBar: AppBar(
        title: const Text(
          'Local Notification',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF4839EB),
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          AnimatedCrossFade(
            firstChild: const SizedBox.shrink(),
            secondChild: Container(
              margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
                border: Border.all(
                  color: const Color(0xFF4839EB).withValues(alpha: 0.2),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: const Color(0xFF4839EB).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.notifications_rounded,
                      color: Color(0xFF4839EB),
                      size: 26,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Notifikasi Lokal',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _pesanBanner,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _tampilkanBanner = false;
                      });
                    },
                    child: Icon(
                      Icons.close,
                      size: 18,
                      color: Colors.grey[400],
                    ),
                  ),
                ],
              ),
            ),
            crossFadeState: _tampilkanBanner
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 300),
          ),

          const SizedBox(height: 30),
          const Icon(
            Icons.notifications_active_rounded,
            size: 70,
            color: Color(0xFF4839EB),
          ),
          const SizedBox(height: 16),
          const Text(
            'Tekan tombol + untuk\nmengirim notifikasi',
            style: TextStyle(fontSize: 15, color: Colors.black54),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          Text(
            'WAKTU TERAKHIR',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Colors.grey[500],
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            _waktuTerakhir,
            style: const TextStyle(
              fontSize: 38,
              fontWeight: FontWeight.bold,
              color: Color(0xFF4839EB),
            ),
          ),

          const SizedBox(height: 28),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                const Icon(Icons.history_rounded, size: 20, color: Color(0xFF4839EB)),
                const SizedBox(width: 8),
                const Text(
                  'Riwayat Notifikasi',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 8),
                if (_riwayatNotifikasi.isNotEmpty)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: const Color(0xFF4839EB),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '${_riwayatNotifikasi.length}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 8),

          Expanded(
            child: _riwayatNotifikasi.isEmpty
                ? Center(
                    child: Text(
                      'Belum ada notifikasi',
                      style: TextStyle(color: Colors.grey[400], fontSize: 14),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _riwayatNotifikasi.length,
                    itemBuilder: (context, index) {
                      final item = _riwayatNotifikasi[index];
                      final nomorUrut = _riwayatNotifikasi.length - index;
                      return Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: Colors.grey.withValues(alpha: 0.15),
                          ),
                        ),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 16,
                              backgroundColor:
                                  const Color(0xFF4839EB).withValues(alpha: 0.1),
                              child: Text(
                                '$nomorUrut',
                                style: const TextStyle(
                                  color: Color(0xFF4839EB),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Waktu: ${item['waktu']}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14,
                                    ),
                                  ),
                                  Text(
                                    item['pesan'] ?? '',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey[500],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (index == 0)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF4839EB).withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Text(
                                  'Baru',
                                  style: TextStyle(
                                    color: Color(0xFF4839EB),
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _kirimNotifikasi,
        tooltip: 'Kirim Notifikasi',
        backgroundColor: const Color(0xFF4839EB),
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
    );
  }
}
