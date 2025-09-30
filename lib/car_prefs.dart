import 'package:car_rentals/text_stylist.dart';
import 'package:flutter/material.dart';
import 'button_stylist.dart';

class CarPrefs extends StatefulWidget {
  const CarPrefs({super.key});

  @override
  State<CarPrefs> createState() => _CarPrefsState();
}

class _CarPrefsState extends State<CarPrefs> {
  int seater = 2;
  int horsePower = 50;

  void increaseHorsePower() {
    setState(() {
      horsePower = horsePower < 500 ? horsePower + 50 : 50;
    });
  }

  void increaseSeaters() {
    setState(() {
      seater = seater < 6 ? seater + 1 : 2;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            TextStylist('How many Seaters? '),
            for (int i = 0; i < seater; i++)
              Image.asset('assets/img/seaters.png', width: 20),
            Expanded(child: SizedBox(width: 50)),
            ButtonStylist(
              onPressed: increaseSeaters,
              child: Text('+'),
            ),
          ],
        ),
        Row(
          children: [
            TextStylist('Horse Power? '),
            SizedBox(width: 10),           
            Text('$horsePower'),
            Image.asset('assets/img/power.png', width: 25),
            SizedBox(width: 10),
            if (horsePower == 500) Text('Max Power!'),
            Expanded(child: SizedBox(width: 50)),
            ButtonStylist(
              onPressed: increaseHorsePower,
              child: Text('+'),
            ),
          ],
        ),
      ],
    );
  }
}
