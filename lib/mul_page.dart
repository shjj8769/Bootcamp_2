import 'package:flutter/material.dart';

class MulPage extends StatefulWidget {
  const MulPage({super.key});

  @override
  State<MulPage> createState() => _MulPageState();
}

class _MulPageState extends State<MulPage> {
  // Property
  late TextEditingController num1Controller;
  late TextEditingController num2Controller;
  late TextEditingController result;

  @override
  void initState() {
    super.initState();
    num1Controller = TextEditingController();
    num2Controller = TextEditingController();
    result = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Multiplication"),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          // mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: SizedBox(
                width: 300,
                child: TextField(
                  controller: num1Controller,
                  textAlign: TextAlign.end,
                  decoration: InputDecoration(
                    labelText: "숫자를입력하세요",
                    border: OutlineInputBorder()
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
                  controller: num2Controller,
                  textAlign: TextAlign.end,
                  decoration: InputDecoration(
                    labelText: "숫자를입력하세요",
                    border: OutlineInputBorder()
                  ),
                  keyboardType: TextInputType.number,
                ),
              ),
            ),
            ElevatedButton(
              onPressed:() => mulNum(),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(5)
                )
              ),
              child: Text("OK")
              ),
              Padding(
                padding: const EdgeInsets.all(40.0),
                child: SizedBox(
                  width: 300,
                  child: TextField(
                    controller: result,
                    readOnly: true,
                    textAlign: TextAlign.end,
                    decoration: InputDecoration(
                      labelText: "곱셈결과",
                      border: UnderlineInputBorder()
                    ),
                  ),
                ),
              )
          ],
        ),
      ),
    );
  } // Build
  
  //---Function---

  void mulNum(){
    int num1 = int.parse(num1Controller.text.trim());
    int num2 = int.parse(num2Controller.text.trim());
    int sum = num1 * num2;

    result.text = "$num1 * $num2 = $sum";
    setState(() {});
  }

} // Class