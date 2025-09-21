import 'package:flutter/material.dart';
import 'package:todoapp/widgets.dart/container.dart';
import 'package:todoapp/widgets.dart/counter.dart';
import 'package:todoapp/classes.dart/task.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List allTasks = [
    Task(title: "Publish video", status: true),
    Task(title: "Laugh louder", status: true),
    Task(title: "GEM", status: true),
    Task(title: "call mom", status: true),
  ];
  changestatus(int index) {
    setState(() {
      {
        allTasks[index].status = !allTasks[index].status;
        
      }
    });
  }
removetask(index)
{
  setState(() {
  allTasks.remove(allTasks[index]);
  });
  
}
removeall(){
  setState(() {
    allTasks.clear();
  });
}
  final mycontoller = TextEditingController();

  myfunc() {
    setState(() {
      allTasks.add(Task(title: mycontoller.text, status: false));
    });
  }

  int activestatue() {
    int mycounter = 0;
    for (var item in allTasks) {
      if (item.status) {
        mycounter++;
      }
    }
    return mycounter;
  }

  // int activestatue() {
  //   int mycounter = 0;
  //   setState(() {
  //     allTasks.forEach((item) {
  //       if (item.status) {
  //         mycounter++;
  //       }
  //     });
  //   });
  //   return mycounter;
  // }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color.fromARGB(255, 110, 119, 134),
        appBar: AppBar(
          actions: [IconButton(onPressed: (){removeall();}, icon: Icon(Icons.delete_forever_rounded),iconSize: 35,color: Colors.red[50],)],
          title: Text(
            "TO DO APP",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 33,
              color: Colors.white,
            ),
          ),
          backgroundColor: Color.fromRGBO(58, 66, 86, 0.7),
        ),
        body: Column(
          children: [
            Counter(completedtasks: activestatue(), allTasks: allTasks.length),
            Container(
              height: 500,
              color: const Color.fromARGB(255, 101, 95, 95),
              child: ListView.builder(
                itemCount: allTasks.length,
                itemBuilder: (BuildContext context, int index) {
                  return box(
                    title: allTasks[index].title,
                    isChecked: allTasks[index].status,
                    myfunc: changestatus,
                    index: index,
                    remove:removetask
                  );
                },
              ),
            ),
          ],
        ),

        floatingActionButton: FloatingActionButton(
          onPressed: () {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return Dialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Container(
                    padding: EdgeInsets.all(20),
                    margin: EdgeInsets.all(10),
                    height: 200,
                    width: 400,

                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TextField(
                          controller: mycontoller,
                          decoration: InputDecoration(
                            hintText: "Add note",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                        SizedBox(height: 20),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);
                            myfunc();
                          },
                          child: Text("ADD"),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
          child: Icon(Icons.add, size: 35),
          backgroundColor: Color.fromARGB(255, 178, 194, 222),
        ),
      ),
    );
  }
}
