import 'package:flutter/material.dart';
import 'package:native_admob_flutter/native_admob_flutter.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter App with Ads',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const BannerAdPage(),
    );
  }
}

class BannerAdPage extends StatefulWidget {
  const BannerAdPage({Key? key}) : super(key: key);

  @override
  _BannerAdPageState createState() => _BannerAdPageState();
}

class _BannerAdPageState extends State<BannerAdPage> {
  late NativeAd _bannerAd;
  bool _isBannerAdLoaded = false;

  @override
  void initState() {
    super.initState();
    _loadBannerAd();
  }

  // Memuat iklan banner
  void _loadBannerAd() {
    _bannerAd = NativeAd(
      adUnitId: 'ca-app-pub-1932460900925218/7845380204', // ID unit iklan banner Anda
      factoryId: 'listTile', // Gunakan ID factory untuk banner
      listener: (event, {message}) {
        if (event == NativeAdEvent.loaded) {
          setState(() {
            _isBannerAdLoaded = true;
          });
          print('Banner Ad loaded');
        } else if (event == NativeAdEvent.failedToLoad) {
          print('Failed to load Banner Ad: $message');
        }
      },
    );

    // Muat iklan
    _bannerAd.load();
  }

  @override
  void dispose() {
    _bannerAd.dispose(); // Jangan lupa dispose iklan saat widget dibuang
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Native Banner Ad Example'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Welcome to Flutter with Ads!'),
            if (_isBannerAdLoaded)
              Container(
                alignment: Alignment.center,
                height: 60, // Sesuaikan tinggi untuk banner
                child: AdWidget(ad: _bannerAd), // Menampilkan banner
              ),
          ],
        ),
      ),
    );
  }
}
