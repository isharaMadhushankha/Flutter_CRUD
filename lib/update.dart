import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Update extends StatefulWidget {
  final int id;
  final String name;

  const Update({super.key, required this.id, required this.name});

  @override
  State<Update> createState() => _UpdateState();
}

class _UpdateState extends State<Update> {
  late TextEditingController newnameController = TextEditingController();

  //get new name from user
  @override
  void initState() {
    super.initState();

    //without this you can't see old value inside the text feild
    newnameController = TextEditingController(text: widget.name);
  }

  //update data functions
  Future<void> updateData() async {
    //prevent update the table with empty data(name)
    if (newnameController.text.isEmpty) return;

    await Supabase.instance.client
        .from('testDB')
        .update({'name': newnameController.text}) //what to update
        //without .eq() - all the rows wil update
        .eq('id', widget.id); // wich roe to update

    //go back after update
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Update"),
        centerTitle: true,
        backgroundColor: Colors.greenAccent,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: newnameController,
              decoration: InputDecoration(
                hintText: "Edit name",
                suffixIcon: Icon(Icons.edit),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
          ElevatedButton(
            onPressed: updateData,
            child: Text("Edit data"),
          ),
        ],
      ),
    );
  }
}
