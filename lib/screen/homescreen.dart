import 'package:flutter/material.dart';
import 'package:merchant_calculator/widget/card_amount.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _HomescreenState();
  }
}

class _HomescreenState extends State<Homescreen> {
  double? result;
  //bool _isLoading = false;
  final TextEditingController _namecontroller = TextEditingController();
  final TextEditingController _amountcontroller = TextEditingController();
  final TextEditingController _perscentagecontroller = TextEditingController();
  final TextEditingController _feescontroller = TextEditingController();

  void calculate() {
    double amount = double.parse(_amountcontroller.text);
    double perscentage = double.parse(_perscentagecontroller.text);
    double fees = double.parse(_feescontroller.text);
    double a = amount * perscentage / 100;
    double b = amount - a;
    double c = b - fees;

    double calculated = c * 275;
    setState(() {
      result = calculated;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFFF66992),
        title: Text(
          "Merchant Calculator",
          style: TextStyle(
            color: Colors.white,
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        elevation: 4,
      ),
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF66992), Color(0xFFA86BB9)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 25),
          child: Expanded(
            child: AnimatedContainer(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
              //height: double.infinity,
              //width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white38,
                shape: BoxShape.rectangle,
                borderRadius: BorderRadius.circular(20),
              ),
              //margin: EdgeInsets.all(8),
              duration: Durations.medium1,

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  TextField(
                    controller: _namecontroller,
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.all(4),
                      label: Text(
                        'Enter the Merchant Name',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w300,
                          color: Colors.white60,
                        ),
                      ),
                      filled: true,
                      fillColor: const Color.fromARGB(76, 255, 255, 255),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  SizedBox(height: 15),

                  TextField(
                    controller: _amountcontroller,
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.all(4),
                      label: Text(
                        'Enter the amount',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w300,
                          color: Colors.white60,
                        ),
                      ),
                      filled: true,
                      fillColor: const Color.fromARGB(76, 255, 255, 255),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  TextField(
                    controller: _perscentagecontroller,
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.all(4),
                      label: Text(
                        'Enter the Perscentage',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w300,
                          color: Colors.white60,
                        ),
                      ),
                      filled: true,
                      fillColor: const Color.fromARGB(76, 255, 255, 255),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  TextField(
                    controller: _feescontroller,
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.all(4),
                      label: Text(
                        'Transaction Fees',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w300,
                          color: Colors.white60,
                        ),
                      ),
                      filled: true,
                      fillColor: const Color.fromARGB(76, 255, 255, 255),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  SizedBox(height: 15),

                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(
                        horizontal: 25,
                        vertical: 10,
                      ),
                      backgroundColor: const Color.fromARGB(255, 109, 52, 124),
                    ),

                    onPressed: () {
                      calculate();
                    },
                    child: Text(
                      'Calculate',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w500,
                        color: const Color.fromARGB(255, 238, 236, 241),
                      ),
                    ),
                  ),
                  SizedBox(height: 25),
                  if (result == null)
                    Padding(
                      padding: EdgeInsetsGeometry.all(15),
                      child: Column(
                        children: [
                          Icon(
                            Icons.money_off_outlined,
                            size: 40,
                            color: Colors.black26,
                          ),
                          SizedBox(height: 2),
                          Text(
                            "No Money found",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: Colors.black26,
                            ),
                          ),
                        ],
                      ),
                    ),
                  if (result != null)
                    CardAmount(
                      amount: _amountcontroller.text,
                      name: _namecontroller.text,
                      result: result.toString(),
                      perscentage: _perscentagecontroller.text,
                      fees: _feescontroller.text,
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
