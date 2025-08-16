import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class counterHome extends StatefulWidget {
  const counterHome({super.key});
  @override
  State<counterHome> createState() => counterHomeState();
}

class counterHomeState extends State<counterHome> {
  @override
  void initState() {
    super.initState();
    loadCounters();
  }

  Future<void> saveCounters() async {
    final prefs = await SharedPreferences.getInstance(); // SharedPreferences のインスタンスを取得して、prefs という変数に入れる
    prefs.setInt('counter1', counter1);
    prefs.setInt('counter2', counter2);
    prefs.setInt('counter3', counter3);
  }

  Future<void> loadCounters() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      counter1 = prefs.getInt('counter1') ?? 0; // prefs.getInt('counter')の結果をcounterに代入 nullだったら 0 を使う
      counter2 = prefs.getInt('counter2') ?? 0;
      counter3 = prefs.getInt('counter3') ?? 0;
      isLoading = false;
    });
  }

  int counter1 = 0;
  int counter2 = 0;
  int counter3 = 0;

  bool isLoading = true;

  void addCounter1() {
    setState(() {
      counter1++;
    });
    saveCounters();
  }

  void addCounter2() {
    setState(() {
      counter2++;
    });
    saveCounters();
  }

  void addCounter3() {
    setState(() {
      counter3++;
    });
    saveCounters();
  }

  void reduceCounter1() {
    setState(() {
      counter1--;
    });
    saveCounters();
  }

  void reduceCounter2() {
    setState(() {
      counter2--;
    });
    saveCounters();
  }

  void reduceCounter3() {
    setState(() {
      counter3--;
    });
    saveCounters();
  }

  void resetCounter1() {
    setState(() {
      counter1 = 0;
    });
    saveCounters();
  }

  void resetCounter2() {
    setState(() {
      counter2 = 0;
    });
    saveCounters();
  }

  void resetCounter3() {
    setState(() {
      counter3 = 0;
    });
    saveCounters();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 「条件 ? 真の場合 : 偽の場合」を入れ子にして背景色を指定
      backgroundColor: counter1 == 0 // counter1が0なら
          ? Colors.white // 背景色を白に
          : (counter1 > 0 ? Colors.lightBlue[100] : Colors.red[100]), // Colors.xxx[100]←色の薄さを指定
      appBar: AppBar(
        title: const Text('ボタンを押したらカウンターが増えるアプリ'),
        backgroundColor: Colors.amber,
      ),
      body: Center(
        child: isLoading
            ? const CircularProgressIndicator() // 読み込み中はこれを表示
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        child: Column(
                          children: [
                            Text(
                              '$counter1',
                              style: TextStyle(
                                fontSize: 50,
                                color: counter1 >= 0 ? Colors.red : Colors.blue,
                              ),
                            ),
                            Container(
                              margin: EdgeInsets.fromLTRB(10, 200, 10, 0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  ElevatedButton(
                                      onPressed: addCounter1,
                                      child: Text('+')),
                                  ElevatedButton(
                                      onPressed: reduceCounter1,
                                      child: Text('-')),
                                  ElevatedButton(
                                      onPressed: resetCounter1,
                                      child: Text('Reset')),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        child: Column(
                          children: [
                            Text(
                              '$counter2',
                              style: TextStyle(
                                fontSize: 50,
                                color: counter2 >= 0 ? Colors.red : Colors.blue,
                              ),
                            ),
                            Container(
                              margin: EdgeInsets.fromLTRB(10, 200, 10, 0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  ElevatedButton(
                                      onPressed: addCounter2,
                                      child: Text('+')),
                                  ElevatedButton(
                                      onPressed: reduceCounter2,
                                      child: Text('-')),
                                  ElevatedButton(
                                      onPressed: resetCounter2,
                                      child: Text('Reset')),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        child: Column(
                          children: [
                            Text(
                              '$counter3',
                              style: TextStyle(
                                fontSize: 50,
                                color: counter3 >= 0 ? Colors.red : Colors.blue,
                              ),
                            ),
                            Container(
                              margin: EdgeInsets.fromLTRB(10, 200, 10, 0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  ElevatedButton(
                                      onPressed: addCounter3,
                                      child: Text('+')),
                                  ElevatedButton(
                                      onPressed: reduceCounter3,
                                      child: Text('-')),
                                  ElevatedButton(
                                      onPressed: resetCounter3,
                                      child: Text('Reset')),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
      ),
    );
  }
}

void main() {
  final a = MaterialApp(
    home: counterHome(),
  );

  runApp(a);
}
