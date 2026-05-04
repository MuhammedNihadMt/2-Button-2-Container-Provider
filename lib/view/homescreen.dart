import 'package:flutter/material.dart';
import 'package:learning30/controller/colorprovider.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final firstColor = context.select<ColorProvider, Color>(
      (p) => p.colorModel.firstContainerColor,
    );

    final secondColor = context.select<ColorProvider, Color>(
      (p) => p.colorModel.secondContainerColor,
    );

    return Scaffold(
      appBar: AppBar(title: Text("2 Container"), centerTitle: true),

      body: Padding(
        padding: EdgeInsets.all(16),

        child: Column(
          children: [
            // First Container
            Container(
              height: 120,
              width: double.infinity,
              alignment: Alignment.center,
              

              decoration: BoxDecoration(
                color: firstColor,
                borderRadius: BorderRadius.circular(16),
              ),

              child: Text("Container 1"),
            ),

            SizedBox(height: 16),

            // Second Container
            Container(
              height: 120,
              width: double.infinity,
              alignment: Alignment.center,

              decoration: BoxDecoration(
                color: secondColor,
                borderRadius: BorderRadius.circular(16),
              ),

              child: Text("Container 2"),
            ),

            SizedBox(height: 16),

            // First Button
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),

              onPressed: () {
                context.read<ColorProvider>().changeFirstContainerColor();
              },

              child: Text("Container 1"),
            ),

            SizedBox(height: 16),

            // Second Button
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),

              onPressed: () {
                context.read<ColorProvider>().changeSecondContainerColor();
              },

              child: Text("Container 2"),
            ),
          ],
        ),
      ),
    );
  }
}
