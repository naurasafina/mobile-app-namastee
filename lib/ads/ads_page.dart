import 'package:flutter/material.dart';
import 'package:native_admob_flutter/native_admob_flutter.dart';

class AdsPage extends StatefulWidget {
  const AdsPage({Key? key}) : super(key: key);

  @override
  AdsPageState createState() => AdsPageState();
}

class AdsPageState extends State<AdsPage> { // Perbaikan nama kelas
  @override
  Widget build(BuildContext context) { // Huruf kapital pada 'Widget'
    return Scaffold(
      body: Center( // Menambahkan widget Center untuk layout yang lebih baik
        child: BannerAd(
          size: BannerSize.ADAPTIVE, // Menambahkan koma di akhir
        ),
      ),
    );
  }
}
