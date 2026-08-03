import 'package:flutter/material.dart';
import 'package:tabbar_team_app/view/add_page.dart';
import 'package:tabbar_team_app/view/div_page.dart';
import 'package:tabbar_team_app/view/mul_page.dart';
import 'package:tabbar_team_app/view/sub_page.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> with SingleTickerProviderStateMixin{
  // Property
  late TabController controller;

  @override
  void initState() {
    super.initState();
    controller = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Team Test'),
      ),
      body: TabBarView(
        controller: controller,
        children: [
          AddPage(),
          SubPage(),
          MulPage(),
          DivPage(),
        ]
      ),
      bottomNavigationBar: Container(
        color: Colors.grey,
        height: 80,
        child: TabBar(
          controller: controller,
          labelColor: Colors.blue,
          indicatorColor: Colors.yellow[300],
          indicatorWeight: 10,
          tabs: [
            Tab(
              icon: Icon(Icons.looks_one),
              text: "Add",
            ),
            Tab(
              icon: Icon(Icons.looks_two),
              text: "Sud",
            ),
            Tab(
              icon: Icon(Icons.looks_3),
              text: "Mul",
            ),
            Tab(
              icon: Icon(Icons.looks_4),
              text: "Div",
            ),
          ]
        ),
      ),
    );
  }
}