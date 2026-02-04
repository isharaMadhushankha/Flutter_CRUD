import 'package:flutter/material.dart';
import 'package:supabase_app/update.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Viewdata extends StatefulWidget {
  const Viewdata({super.key});

  @override
  State<Viewdata> createState() => _ViewdataState();
}

class _ViewdataState extends State<Viewdata> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("View Data"),
        backgroundColor: Colors.amber,
        centerTitle: true,
      ),
      body: const Appbody(),
    );
  }
}

class Appbody extends StatefulWidget {
  const Appbody({super.key});

  @override
  State<Appbody> createState() => _AppbodyState();
}

class _AppbodyState extends State<Appbody> {
  List<dynamic> data = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  Future<void> fetchData() async {
    final response = await Supabase.instance.client
        .from('testDB')
        .select()
        .order('id', ascending: false);

    setState(() {
      data = response;
      isLoading = false;
    });
  }

  //delete function
  //int id is to find wich row you want to delete
  Future<void> deleteData(int id) async {
    //delete the row according to the id
    //without .eq-all the rows delete
   
    
    await Supabase.instance.client.from('testDB').delete().eq('id',id);

    //refresh the list after the delete
    fetchData();

  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (data.isEmpty) {
      return const Center(child: Text("No data found"));
    }

    return ListView.builder(
      itemCount: data.length,
      itemBuilder: (context, index) {
        return Card(
          child: ListTile(
            leading: const Icon(Icons.person),
            title: Text(data[index]['name'].toString()),
            trailing: Row(// to show update and delete
              mainAxisSize: MainAxisSize.min, // mandatory,mention the size
              children: [
                IconButton(onPressed: (){
                   Navigator.push(context, MaterialPageRoute(builder: (context) => Update(
                    id:data[index]['id'],// pass Id
                    name:data[index]['name'] // pass name
                   ),));
                }, icon: Icon(Icons.edit)),
                IconButton(onPressed: (){
                  deleteData(data[index]['id']);
                }, icon: Icon(Icons.delete)),
              ],
            ),
          ),
        );
      },
    );
  }
}

