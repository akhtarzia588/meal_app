import 'package:flutter/material.dart';

class CardAmount extends StatelessWidget {
  final String name;
  final String amount;
  final String result;
  final String perscentage;
  final String fees;
  const CardAmount({
    super.key,
    required this.amount,
    required this.name,
    required this.result,
    required this.perscentage,
    required this.fees,
  });
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 20, vertical: 10),
          child: AnimatedContainer(
            height: 230,
            width: 220,
            decoration: BoxDecoration(
              color: Color.fromARGB(61, 168, 107, 185),
              borderRadius: BorderRadius.circular(20),
            ),
            duration: Durations.medium2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 10),
                Text(
                  name,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 15),
                Text(
                  'USD: $amount',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 15),
                Text(
                  '$perscentage %',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 15),
                Text(
                  'USD: $fees',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 15),
                Text(
                  'PKR: $result',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
