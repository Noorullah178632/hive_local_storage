import 'package:flutter/material.dart';
import 'package:hive_local_data/hive_view_model.dart';
import 'package:provider/provider.dart';

class NextScreen extends StatefulWidget {
  const NextScreen({super.key});

  @override
  State<NextScreen> createState() => _NextScreenState();
}

class _NextScreenState extends State<NextScreen> {
  @override
  Widget build(BuildContext context) {
    return Consumer<HiveViewModel>(
      builder: (context, vm, child) {
        return Scaffold(
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              _deleteAllData(context, vm);
            },
            child: Icon(Icons.delete),
          ),
          appBar: AppBar(
            backgroundColor: Colors.blue,
            title: Text("Detail Screen"),
            centerTitle: true,
          ),
          body: ListView.builder(
            itemCount: vm.items.length,
            itemBuilder: (context, index) {
              return Container(
                margin: EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: ListTile(
                  title: Text(
                    vm.items[index]["title"] ?? "",
                    style: TextStyle(
                      fontWeight: FontWeight.w900,
                      color: Colors.black,
                      fontSize: 20,
                    ),
                  ),
                  subtitle: Text(
                    vm.items[index]["description"] ?? "",
                    style: TextStyle(color: Colors.black, fontSize: 13),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(width: 29),
                      IconButton(
                        icon: Icon(Icons.edit, color: Colors.blue),
                        onPressed: () {
                          _showEditeDialog(context, vm, index, vm.items[index]);
                        },
                      ),
                      IconButton(
                        icon: Icon(Icons.delete, color: Colors.red),
                        onPressed: () {
                          _deleteAlert(context, vm, index);
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  //alert dialog for deleting the data
  Future<void> _deleteAlert(BuildContext context, HiveViewModel vm, int index) {
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          content: Text("Are you sure, you wanna delete this ?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("No"),
            ),
            ElevatedButton(
              onPressed: () {
                vm.deleteItem(index);
                Navigator.pop(context);
              },
              child: Text("Yes"),
            ),
          ],
        );
      },
    );
  }

  //To clear all the data from the hive
  Future<void> _deleteAllData(BuildContext context, HiveViewModel vm) {
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          content: Text("Are you sure, you wanna delete all data ?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("No"),
            ),
            ElevatedButton(
              onPressed: () {
                vm.deleteAllData();
                Navigator.pop(context);
              },
              child: Text("Yes"),
            ),
          ],
        );
      },
    );
  }

  Future<void> _showEditeDialog(
    BuildContext context,
    HiveViewModel vm,
    int index,
    dynamic item,
  ) {
    TextEditingController Etitle = TextEditingController(
      text: item["title"],
    ); //this mean that when the alert box opened . In the title section the old title will be written after that i will edit it . same for the description
    TextEditingController Edesc = TextEditingController(
      text: item["description"],
    );
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: Etitle,
                decoration: InputDecoration(label: Text("title")),
              ),
              TextField(
                decoration: InputDecoration(label: Text("description")),
                controller: Edesc,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                vm.updateItem(index, Etitle.text, Edesc.text);
                Navigator.pop(context);
              },
              child: Text("Update"),
            ),
          ],
        );
      },
    );
  }
}
