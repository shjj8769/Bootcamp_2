import 'package:flutter/material.dart';

class DivPage extends StatefulWidget {
  const DivPage({super.key});

  @override
  State<DivPage> createState() => _DivPageState();
}

class _DivPageState extends State<DivPage> {
  // Property
  late TextEditingController div1EditingController;
  late TextEditingController div2EditingController;
  late TextEditingController divResult;

  @override
  void initState() {
    super.initState();
    div1EditingController = TextEditingController();
    div2EditingController = TextEditingController();
    divResult = TextEditingController();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Division'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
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
                  controller: div1EditingController,
                  decoration: InputDecoration(
                    labelText: '숫자를 입력하세요.',
                    border: OutlineInputBorder(),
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
                  controller: div2EditingController,
                  decoration: InputDecoration(
                    labelText: '숫자를 입력하세요.',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: _divresult,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(5)
                ),
              ), 
              child: Text('OK'),
            ),
            Padding(
              padding: const EdgeInsets.all(40.0),
              child: SizedBox(
                width: 300,
                child: TextField(
                  textAlign: TextAlign.end,
                  controller: divResult,
                  readOnly: true,
                  decoration: InputDecoration(
                    labelText: '나눗셈 결과',
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  } // build

  void _divresult(){
    if(div1EditingController.text.trim().isNotEmpty && div2EditingController.text.trim().isNotEmpty){
      double divfirst = double.parse(div1EditingController.text.trim());
      double divsecond = double.parse(div2EditingController.text.trim());
      double div = divfirst / divsecond;

      divResult.text = "$divfirst / $divsecond = $div";
    }
    setState(() {});
  }



  
} // class