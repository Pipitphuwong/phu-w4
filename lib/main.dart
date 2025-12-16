import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  // รายการสิ่งที่สนใจ
  final List<FavoriteItem> favorites = [
    FavoriteItem(
      name: "Ferrari F40",
      brand: "Ferrari ",
      engineSize: "3000cc",
      imageUrl: "assets/images/F40.png",
    ),
    FavoriteItem(
      name: "Forza 750",
      brand: "Honda",
      engineSize: "750cc",
      imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTcga9rASZiKN7Q5HcltTF_Hxp6SuHAeR4KtA&s",
    ),
    FavoriteItem(
      name: "Honda NSX เฟอร์รารี่ญี่ปุ่น",
      brand: "Honda",
      engineSize: "3000cc",
      imageUrl: "assets/images/f40jpn.jpg", // ใช้ asset
    ),
  ];

  // ฟังก์ชันเลือก Image widget ตาม URL หรือ Asset
  Widget imageWidget(String imageUrl) {
    if (imageUrl.startsWith('http')) {
      return Image.network(
        imageUrl,
        width: 200,
        height: 200,
        fit: BoxFit.cover,
      );
    } else {
      return Image.asset(
        imageUrl,
        width: 200,
        height: 200,
        fit: BoxFit.cover,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Interest App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: Scaffold(
        appBar: AppBar(title: Text('สิ่งที่ฉันสนใจ')),
        body: ListView.builder(
          itemCount: favorites.length,
          itemBuilder: (context, index) {
            final item = favorites[index];
            return Card(
              margin: EdgeInsets.all(10),
              child: Padding(
                padding: EdgeInsets.all(10),
                child: Row(
                  children: [
                    imageWidget(item.imageUrl),
                    SizedBox(width: 20),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Name: ${item.name}',
                              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          Text('Brand: ${item.brand}'),
                          Text('Engine Size: ${item.engineSize}'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

// คลาสเก็บข้อมูลสิ่งที่สนใจ
class FavoriteItem {
  final String name;
  final String brand;
  final String engineSize;
  final String imageUrl;

  FavoriteItem({
    required this.name,
    required this.brand,
    required this.engineSize,
    required this.imageUrl,
  });
}