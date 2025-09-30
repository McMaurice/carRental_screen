import 'package:car_rentals/car_prefs.dart';
import 'package:car_rentals/text_stylist.dart';
import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Car Rental'),
        backgroundColor: Colors.cyan[700],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            color: Colors.cyan[200],
            padding: EdgeInsets.all(10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextStylist('Whats car are you looking for?'),
                Expanded(child: Image.asset('assets/img/pic1.png')),
              ],
            ),
          ),
          Container(
            color: Colors.cyan[100],
            padding: EdgeInsets.all(20),
            child: CarPrefs(),
          ),
          Expanded(
            child: Image.asset('assets/img/pic0.jpg', fit: BoxFit.cover),
          ),
        ],
      ),
    );
  }
}
