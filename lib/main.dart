import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(
  home: Scaffold(
    appBar: AppBar(
      title: Text("About Abduvali",
          style: TextStyle(
              fontSize: 20, fontWeight: FontWeight.bold
          )),
      backgroundColor: Colors.lightBlueAccent,
      centerTitle: true,
    ),
    body: SingleChildScrollView(
      child: Column(
        children: [
          Card(
            margin: EdgeInsets.all(20),
            child: Padding(
              padding: EdgeInsets.all(15),
              child: Column(
                children: [
                  Text("Malumot",
                    style: TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold
                    ),
                  ),
                  SizedBox(height: 8),
                  Text("Erkinjonov Abduvali.2013yil 11may")
                ],
              ),
            ),
            elevation: 12.0,
            shadowColor: Colors.blueAccent,
          ),
          Card(
            margin: EdgeInsets.all(20),
            child: Padding(padding: EdgeInsets.all(15),
              child: Column(
                children: [
                  Text("O'qigan joyi va o'qigan fanlari",
                    style: TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold
                    ),
                  ),
                  SizedBox(height: 8),
                  Text("ABU-TECH o'quv markazi,IT o'qiydi , ILTS o'qiydi")
                ],
              ),
            ),
            elevation: 12.0,
            shadowColor: Colors.blueAccent,
          ),





          Card(
            margin: EdgeInsets.all(20),
            child: Padding(padding: EdgeInsets.all(15),
              child: Column(
                children: [
                  Text("Erkinjonov Abduvali",
                    style: TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  ),
));
