import 'package:flutter/material.dart';

class SubPage extends StatefulWidget {
  const SubPage({super.key});

  @override
  State<SubPage> createState() => _SubPageState();
}

class _SubPageState extends State<SubPage> {
  late TextEditingController subNum1Controller;
  late TextEditingController subNum2COntroller;
  late TextEditingController resultController;
  late int subresult;

  @override
  void initState() {
    super.initState();
    subNum1Controller = TextEditingController();
    subNum2COntroller = TextEditingController();
    resultController = TextEditingController();
    subresult = 0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Substraction Page'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: SizedBox(
                width: 300,
                child: TextField(
                  textAlign: TextAlign.end,
                  controller: subNum1Controller,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: '첫 번째 숫자를 입력 하세요.',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: SizedBox(
                width: 300,
                child: TextField(
                  textAlign: TextAlign.end,
                  controller: subNum2COntroller,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: '두 번째 숫자를 입력 하세요.',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                subNum();
              },
              child: Text('OK'),
            ),
            Padding(
              padding: const EdgeInsets.all(40.0),
              child: SizedBox(
                width: 300,
                child: TextField(
                  textAlign: TextAlign.end,
                  controller: resultController,
                  readOnly: true,
                  decoration: InputDecoration(labelText: '뺄셈 결과'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Function
  void subNum() {
    if (subNum1Controller.text.trim().isEmpty ||
        subNum2COntroller.text.trim().isEmpty) {
      errorSnackbar();
    } else {
      int num1 = int.parse(subNum1Controller.text.trim());
      int num2 = int.parse(subNum2COntroller.text.trim());

      subresult = num1 - num2;
      resultController.text = '$num1 - $num2 = $subresult';
    }
  }

  void errorSnackbar() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('숫자를 입력하세요.'),
        duration: Duration(seconds: 2),
        backgroundColor: Colors.red,
      ),
    );
  }
}