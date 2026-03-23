import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<StatefulWidget> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int _teama = 0;
  int _teamb = 0;

  void _increaseTeamA(int t) {
    setState(() {
      _teama += t;
    });
  }

  void _increaseTeamB(int t) {
    setState(() {
      _teamb += t;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'title',
      home: Scaffold(
        appBar: AppBar(
          title: Text('Basketball'),
          backgroundColor: Colors.amber,
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  height: 300,
                  child: Column(
                    children: [
                      Text('Team A', style: TextStyle(fontSize: 32)),
                      Text(
                        '$_teama',
                        style: TextStyle(
                          fontSize: 100,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.amber,
                          padding: EdgeInsets.symmetric(
                            vertical: 10,
                            horizontal: 32,
                          ),
                        ),
                        onPressed: () => {_increaseTeamA(1)},
                        child: Text(
                          'Add 1',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.amber,
                          padding: EdgeInsets.symmetric(
                            vertical: 10,
                            horizontal: 32,
                          ),
                        ),
                        onPressed: () => {_increaseTeamA(2)},
                        child: Text(
                          'Add 2',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  height: 200,
                  child: const VerticalDivider(
                    width: 20,
                    color: Colors.amber,
                    thickness: 1,
                  ),
                ),
                Container(
                  height: 300,
                  child: Column(
                    children: [
                      Text('Team B', style: TextStyle(fontSize: 32)),
                      Text(
                        '$_teamb',
                        style: TextStyle(
                          fontSize: 100,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.amber,
                          padding: EdgeInsets.symmetric(
                            vertical: 10,
                            horizontal: 32,
                          ),
                        ),
                        onPressed: () => {_increaseTeamB(1)},
                        child: Text(
                          'Add 1',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.amber,
                          padding: EdgeInsets.symmetric(
                            vertical: 10,
                            horizontal: 32,
                          ),
                        ),
                        onPressed: () => {_increaseTeamB(2)},
                        child: Text(
                          'Add 2',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                padding: EdgeInsets.symmetric(vertical: 10, horizontal: 32),
              ),
              onPressed: () => {_increaseTeamA(1), _increaseTeamB(1)},
              child: Text(
                'Add 1',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
