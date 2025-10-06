import 'package:flutter/material.dart';
import 'package:myapp/BoardScreen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sudoku Game',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const TitleScreen(),
    );
  }
}

class TitleScreen extends StatefulWidget {
  const TitleScreen({super.key});

  @override
  State<TitleScreen> createState() {
    return new _TitleScreen();
  }
}

class _TitleScreen extends State<TitleScreen> {
  @override
  Widget build(BuildContext context) {
    const String appTitle = 'Play Sudoku!';
    return Scaffold(
      appBar: new AppBar(title: const Text(appTitle)),
      body: Column(
        children: [
          Text('Select Difificulty'),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                child: Text("Easy"),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (context) => const BoardScreen(data: 40),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
              ),
              ElevatedButton(
                child: Text('Medium'),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (context) => const BoardScreen(data:30),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(backgroundColor: Colors.yellow),
              ),
              ElevatedButton(
                child: Text('Hard'),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (context) => const BoardScreen(data: 24),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
