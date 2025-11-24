import 'package:flutter/material.dart';
import 'counter_page.dart'; // ต้อง import หน้า CounterPage ด้วย

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login Page")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 50),
            // โลโก้จาก URL
            Center(
              child: Image.network(
                'https://upload.wikimedia.org/wikipedia/commons/thumb/0/0f/Nissan_logo.svg/2560px-Nissan_logo.svg.png',
                width: 150,
                height: 150,
              ),
            ),
            const SizedBox(height: 30),
            TextField(
              decoration: const InputDecoration(
                labelText: "Username",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Password",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                // กดปุ่ม Login แล้วไปหน้า CounterPage
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const CounterPage()),
                );
              },
              child: const Text("Login"),
            ),
          ],
        ),
      ),
    );
  }
}
