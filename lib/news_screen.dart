import 'package:flutter/material.dart';

class NewsScreen extends StatelessWidget {
  const NewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("adfaf")),

      body: SingleChildScrollView(
        child: Column(
          children: List.generate(5, (index) {
            return Column(
              mainAxisAlignment: .start,
              crossAxisAlignment: .center,
              children: [
                Container(
                  width: 400,
                  height: 170,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Image.asset("assets/download.jpg"),
                ),
                Text(" ahmed"),
              ],
            );
          }),
        ),
      ),
    );
  }
}
