import 'package:flutter/material.dart';
import 'dart:math' as Math;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: "CW2",
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int num = 0;
  String num1 = "";
  String num2 = "";
  String operator = "";
  String showVal = "0";
  double result = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Calculattor")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(showVal, style: const TextStyle(fontSize: 40)),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      if (operator.isEmpty) {
                        num1 += "7";
                        showVal = num1;
                      } else {
                        num2 += "7";
                        showVal = num2;
                      }
                    });
                  },
                  child: const Text("7", style: TextStyle(fontSize: 20)),
                ),
                const SizedBox(width: 10),
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      if (operator.isEmpty) {
                        num1 += "8";
                        showVal = num1;
                      } else {
                        num2 += "8";
                        showVal = num2;
                      }
                    });
                  },
                  child: const Text("8", style: TextStyle(fontSize: 20)),
                ),
                const SizedBox(width: 10),
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      if (operator.isEmpty) {
                        num1 += "9";
                        showVal = num1;
                      } else {
                        num2 += "9";
                        showVal = num2;
                      }
                    });
                  },
                  child: const Text("9", style: TextStyle(fontSize: 20)),
                ),
                const SizedBox(width: 10),
                FloatingActionButton(
                  onPressed: () {
                    operator = "+";
                  },
                  child: const Text("+", style: TextStyle(fontSize: 20)),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      if (operator.isEmpty) {
                        num1 += "4";
                        showVal = num1;
                      } else {
                        num2 += "4";
                        showVal = num2;
                      }
                    });
                  },
                  child: const Text("4", style: TextStyle(fontSize: 20)),
                ),
                const SizedBox(width: 10),
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      if (operator.isEmpty) {
                        num1 += "5";
                        showVal = num1;
                      } else {
                        num2 += "5";
                        showVal = num2;
                      }
                    });
                  },
                  child: const Text("5", style: TextStyle(fontSize: 20)),
                ),
                const SizedBox(width: 10),
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      if (operator.isEmpty) {
                        num1 += "6";
                        showVal = num1;
                      } else {
                        num2 += "6";
                        showVal = num2;
                      }
                    });
                  },
                  child: const Text("6", style: TextStyle(fontSize: 20)),
                ),
                const SizedBox(width: 10),
                FloatingActionButton(
                  onPressed: () {
                    operator = "-";
                  },
                  child: const Text("-", style: TextStyle(fontSize: 20)),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      if (operator.isEmpty) {
                        num1 += "1";
                        showVal = num1;
                      } else {
                        num2 += "1";
                        showVal = num2;
                      }
                    });
                  },
                  child: const Text("1", style: TextStyle(fontSize: 20)),
                ),
                const SizedBox(width: 10),
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      if (operator.isEmpty) {
                        num1 += "2";
                        showVal = num1;
                      } else {
                        num2 += "2";
                        showVal = num2;
                      }
                    });
                  },
                  child: const Text("2", style: TextStyle(fontSize: 20)),
                ),
                const SizedBox(width: 10),
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      if (operator.isEmpty) {
                        num1 += "3";
                        showVal = num1;
                      } else {
                        num2 += "3";
                        showVal = num2;
                      }
                    });
                  },
                  child: const Text("3", style: TextStyle(fontSize: 20)),
                ),
                const SizedBox(width: 10),
                FloatingActionButton(
                  onPressed: () {
                    operator = "*";
                  },
                  child: const Text("*", style: TextStyle(fontSize: 20)),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      if (operator.isEmpty) {
                        num1 += "0";
                        showVal = num1;
                      } else {
                        num2 += "0";
                        showVal = num2;
                      }
                    });
                  },
                  child: const Text("0", style: TextStyle(fontSize: 20)),
                ),
                const SizedBox(width: 10),
                FloatingActionButton(
                  backgroundColor: Colors.purple,
                  onPressed: () {
                    setState(() {
                      num1 = "";
                      num2 = "";
                      operator = "";
                      showVal = "0";
                    });
                  },
                  child: const Text("C", style: TextStyle(fontSize: 20)),
                ),
                const SizedBox(width: 10),
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      if (num1 == "" || num2 == "") return;
                      if (operator == "+") {
                        result = double.parse(num1) + double.parse(num2);
                      } else if (operator == "-") {
                        result = double.parse(num1) - double.parse(num2);
                      } else if (operator == "*") {
                        result = double.parse(num1) * double.parse(num2);
                      } else if (operator == "/") {
                        result = double.parse(num1) / double.parse(num2);
                      } else if (operator == "%") {
                        result =
                            (double.parse(num1) / 100) * double.parse(num2);
                      } else if (operator == "^") {
                        result =
                            Math.pow(double.parse(num1), double.parse(num2))
                                .toDouble();
                      }

                      showVal = result.toString();
                      num1 = result.toString();
                      num2 = "";
                      operator = "=";
                    });
                  },
                  child: const Text("=", style: TextStyle(fontSize: 20)),
                ),
                const SizedBox(width: 10),
                FloatingActionButton(
                  onPressed: () {
                    operator = "/";
                  },
                  child: const Text("/", style: TextStyle(fontSize: 20)),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  backgroundColor: Colors.blue,
                  onPressed: () {
                    setState(() {
                      // ถ้ายังไม่มี operator → ลบ num1
                      if (operator.isEmpty || operator == "=") {
                        if (num1.isNotEmpty) {
                          num1 = num1.substring(0, num1.length - 1);
                          showVal = num1.isEmpty ? "0" : num1;
                        }
                      }
                      // ถ้ามี operator แล้ว → ลบ num2
                      else {
                        if (num2.isNotEmpty) {
                          num2 = num2.substring(0, num2.length - 1);
                          showVal = num2.isEmpty ? "0" : num2;
                        }
                      }
                    });
                  },
                  child: const Text(
                    "DEL",
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                FloatingActionButton(
                  backgroundColor: Colors.red,
                  onPressed: () {
                    operator = "%";
                  },
                  child: const Text("%",
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                      )),
                ),
                const SizedBox(width: 10),
                FloatingActionButton(
                  backgroundColor: Colors.red,
                  onPressed: () {
                    setState(() {
                      operator = "^";
                      num2 = "";
                    });
                  },
                  child: const Text("^",
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                      )),
                ),
                const SizedBox(width: 10),
                FloatingActionButton(
                  backgroundColor: Colors.red,
                  onPressed: () {
                    setState(() {
                      // ถ้า operator ยังไม่ถูกเลือก → คำนวณจาก num1
                      if (operator.isEmpty || operator == "=") {
                        if (num1.isNotEmpty) {
                          double val = double.parse(num1);
                          double sqrtVal = Math.sqrt(val);
                          num1 = sqrtVal.toString();
                          showVal = num1;
                        }
                      }
                      // ถ้ามี operator แล้ว → คำนวณจาก num2
                      else {
                        if (num2.isNotEmpty) {
                          double val = double.parse(num2);
                          double sqrtVal = Math.sqrt(val);
                          num2 = sqrtVal.toString();
                          showVal = num2;
                        }
                      }
                    });
                  },
                  child: const Text("√",
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                      )),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
