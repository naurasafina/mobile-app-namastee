import 'package:flutter/material.dart';
import 'package:native_admob_flutter/native_admob_flutter.dart';

class IntroPage extends StatefulWidget {
  const IntroPage({Key? key}) : super(key: key);

  @override
  _IntroPageState createState() => _IntroPageState();
}

class _IntroPageState extends State<IntroPage> {
  BannerAdController? _bannerAdController;

  @override
  void initState() {
    super.initState();
    _bannerAdController = BannerAdController(); // Controller dibuat tanpa memuat secara eksplisit
  }

  @override
  void dispose() {
    _bannerAdController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[50],
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: Text(
                'Selamat Datang di IntroPage!',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          // Tambahkan iklan banner di bagian bawah
          BannerAd(
            controller: _bannerAdController,
            unitId: 'ca-app-pub-1932460900925218/7845380204', // Unit ID Banner Anda
            size: BannerSize.ADAPTIVE,
            builder: (context, child) {
              return Container(
                alignment: Alignment.center,
                width: MediaQuery.of(context).size.width,
                color: Colors.grey[200],
                child: child,
              );
            },
            loading: Center(child: CircularProgressIndicator()),
            error: Text('Tidak dapat memuat iklan'),
          ),
        ],
      ),
    );
  }
}
