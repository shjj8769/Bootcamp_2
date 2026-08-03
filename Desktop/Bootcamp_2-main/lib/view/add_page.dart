import 'package:flutter/material.dart';

class FirstPage extends StatefulWidget {
  const FirstPage({super.key});

  @override
  State<FirstPage> createState() => _FirstPageState();
}

class _FirstPageState extends State<FirstPage> {
  // Property
  late TextEditingController textEditingController;
  late TextEditingController num1Controller;
  late TextEditingController num2Controller;
  late TextEditingController num3Controller;
  late String result;

  @override
  void initState() {
    super.initState();
    textEditingController = TextEditingController();
    num1Controller = TextEditingController();
    num2Controller = TextEditingController();
    num3Controller = TextEditingController();
    result = "";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add Page'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: SizedBox(
                width: 300,
                child: TextField(
                  textAlign: TextAlign.end,
                  controller: num1Controller,
                  decoration: InputDecoration(
                    labelText: '숫자를 입력하세요',
                    border: OutlineInputBorder(
                    ),
                  ),
                  keyboardType: TextInputType.number,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: SizedBox(
                width: 300,
                child: TextField(
                  textAlign: TextAlign.end,
                  controller: num2Controller,
                  decoration: InputDecoration(
                    labelText: '숫자를 입력하세요',
                    border: OutlineInputBorder(
                    ),
                  ),
                  keyboardType: TextInputType.number,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: addAction, 
              child: Text('더하기'),
              ),
              Padding(
                padding: const EdgeInsets.all(40.0),
                child: SizedBox(
                  width: 300,
                  child: TextField(
                    textAlign: TextAlign.end,
                    controller: num3Controller,
                    decoration: InputDecoration(
                      labelText: '합계'
                    ),
                  ),
                ),
              )
          ],
        ),
      ),
    );
  } // build

  // ----- function ------
    void _snackBar(String message, Color color){
        ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
        content: Text(message),
        duration: Duration(seconds: 2),
        backgroundColor: color,
        )
      );
  }

void addAction() {
  if (num1Controller.text.trim().isNotEmpty &&
      num2Controller.text.trim().isNotEmpty) {

    int num1 = int.parse(num1Controller.text.trim());
    int num2 = int.parse(num2Controller.text.trim());
    int sum = num1 + num2;

    num3Controller.text = '$num1 + $num2 = $sum'; 
    setState(() {});

  } else {
    _snackBar("숫자를 입력하세요", Colors.red);
  }
  }

}