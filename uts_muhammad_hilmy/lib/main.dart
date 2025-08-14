import 'package:flutter/material.dart';
import 'model/menu.dart';
import 'model/pesanan.dart';
import 'view/welcome_page.dart';
import 'view/menu_page.dart';
import 'view/cart_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final Cart cart = Cart();

  List<MenuItem> menuList = [
    MenuItem(
      nama: "Nasi Goreng",
      deskripsi: "Nasi goreng spesial dengan telur dan ayam",
      harga: 20000,
      imageUrl: "https://tse1.mm.bing.net/th/id/OIP.wcQIQytb7b55P--hLOQHegHaHr?pid=Api&P=0&h=180",
    ),
    MenuItem(
      nama: "Mie Ayam",
      deskripsi: "Mie ayam lezat dengan pangsit",
      harga: 15000,
      imageUrl: "https://tse2.mm.bing.net/th/id/OIP.J2FkQTnX_h__qYlLhx8DYgHaHa?pid=Api&P=0&h=180",
    ),
    MenuItem(
      nama: "Es Teh Manis",
      deskripsi: "Segelas es teh manis dingin",
      harga: 5000,
      imageUrl: "https://tse3.mm.bing.net/th/id/OIP.mtDFhgjxNQ42jgnp2Bq-DAHaE5?pid=Api&P=0&h=180",
    ),

    MenuItem(
      nama: "Es Kelapa",
      deskripsi: "Nikmat Yang Tiada Tara",
      harga: 5000,
      imageUrl: "https://tse1.mm.bing.net/th/id/OIP.pxKdjYcNkP-xdk8DRsj69wHaFj?pid=Api&P=0&h=180",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Warung Mas Hilmy',
      theme: ThemeData(primarySwatch: Colors.orange),
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => WelcomePage(),
        '/menu': (context) => MenuPage(
              menu: menuList,
              cart: cart,
              onChanged: () => setState(() {}),
            ),
        '/cart': (context) => CartPage(
              cart: cart,
              onChanged: () => setState(() {}),
            ),
      },
    );
  }
}
