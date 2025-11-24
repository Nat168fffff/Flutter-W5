import 'package:flutter/material.dart';

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int counter = 0;

  void _changeCounter(int value) {
    setState(() {
      counter += value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Counter App")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "$counter",
              style: const TextStyle(fontSize: 50),
            ),
            const SizedBox(height: 40),
            // Grid 2x2 สำหรับปุ่ม
            SizedBox(
              width: 200,
              child: GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                children: [
                  ElevatedButton(
                    onPressed: () => _changeCounter(1),
                    child: const Text("+1"),
                  ),
                  ElevatedButton(
                    onPressed: () => _changeCounter(5),
                    child: const Text("+5"),
                  ),
                  ElevatedButton(
                    onPressed: () => _changeCounter(-1),
                    child: const Text("-1"),
                  ),
                  ElevatedButton(
                    onPressed: () => _changeCounter(-5),
                    child: const Text("-5"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
