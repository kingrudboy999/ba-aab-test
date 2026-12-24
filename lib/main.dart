import 'package:material_ui/material_ui.dart';

import 'scan_screen.dart';

const appTitle = "Door Scan";

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: appTitle,
      theme: ThemeData(colorSchemeSeed: const Color(0xFF0B57D0), useMaterial3: true),
      darkTheme: ThemeData(colorSchemeSeed: const Color(0xFF0B57D0), brightness: Brightness.dark, useMaterial3: true),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _count = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(appTitle),
        actions: [IconButton(icon: const Icon(Icons.qr_code_scanner), tooltip: 'Scan', onPressed: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const ScanScreen())))],
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('You pressed the button this many times:'),
            Text('$_count', style: Theme.of(context).textTheme.headlineMedium),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => setState(() => _count++),
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
