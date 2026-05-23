import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

void main() {
WidgetsFlutterBinding.ensureInitialized();
MobileAds.instance.initialize();
runApp(MyApp());
}

class MyApp extends StatelessWidget {
@override
Widget build(BuildContext context) {
return MaterialApp(
debugShowCheckedModeBanner: false,
home: HomeScreen(),
);
}
}

class HomeScreen extends StatefulWidget {
@override
_HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

late BannerAd bannerAd;
bool isAdLoaded = false;

@override
void initState() {
super.initState();

bannerAd = BannerAd(
adUnitId: 'ca-app-pub-3940256099942544/6300978111', // Test Banner Ad
size: AdSize.banner,
request: AdRequest(),
listener: BannerAdListener(
onAdLoaded: (ad) {
setState(() {
isAdLoaded = true;
});
},
onAdFailedToLoad: (ad, error) {
ad.dispose();
print(error);
},
),
);

bannerAd.load();
}

@override
void dispose() {
bannerAd.dispose();
super.dispose();
}

@override
Widget build(BuildContext context) {

return Scaffold(
appBar: AppBar(
title: Text("Flutter Banner Ads"),
),

body: Column(
children: [

Expanded(
child: Center(
child: Text(
"Your App Content",
style: TextStyle(fontSize: 24),
),
),
),

if (isAdLoaded)
Container(
width: bannerAd.size.width.toDouble(),
height: bannerAd.size.height.toDouble(),
child: AdWidget(ad: bannerAd),
),

],
),
);
}
}