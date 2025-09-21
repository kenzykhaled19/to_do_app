import 'package:flutter/material.dart';

class Counter extends StatelessWidget {
   Counter({super.key ,required this.completedtasks,required this.allTasks});
int completedtasks;
int allTasks;
  @override
  Widget build(BuildContext context) {
    return   Padding(
              padding: const EdgeInsets.all(14.0),
              child: Text("${completedtasks}/${allTasks}",
              
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: completedtasks == allTasks ? Colors.green : Colors.white,
              ),
            ));
            
  }
}