import 'package:flutter/material.dart';
import 'package:supabase_app/veiwdata.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'veiwdata.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: "https://ibwlbmhpoqgltfhuvkkv.supabase.co",
    anonKey: "sb_publishable_6n9STjMtt3qUn2NwmhmLSA_AICUHr9U",
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Supabase Demo',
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
  final TextEditingController nameController = TextEditingController();

  Future<void> saveData() async {
    if (nameController.text.isEmpty) return;

    await Supabase.instance.client
        .from('testDB')
        .insert({'name': nameController.text});

    nameController.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Data saved successfully")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Supabase Connection"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: nameController,
              decoration: InputDecoration(
                hintText: "Enter your name",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
          ElevatedButton(
            onPressed: saveData,
            child: const Text("Save Data"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => Viewdata(),
                ),
              );
            },
            child: const Text("View Data"),
          ),
        ],
      ),
    );
  }
}
