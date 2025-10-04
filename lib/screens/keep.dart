// import 'package:flutter/material.dart';
// import 'package:todoey_flutter/screens/add_task_screen.dart';
// import 'package:todoey_flutter/widgets/task_list.dart';

// class TasksScreen extends StatelessWidget {
//   TasksScreen({super.key});

//   String _addedTask = '';

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.lightBlueAccent,
//       floatingActionButton: FloatingActionButton(
//         onPressed: () async {
//           String? taskTitle = await showModalBottomSheet(
//             context: context,
//             isScrollControlled: true,
//             builder: (context) => AddTaskScreen(),
//           );

//           if (taskTitle != null && taskTitle.isNotEmpty) {
//             _addedTask = taskTitle;
//           }
//         },
//         backgroundColor: Colors.lightBlueAccent,
//         child: Icon(Icons.add),
//       ),
//       body: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Container(
//             padding: EdgeInsets.only(
//               top: 60.0,
//               left: 30,
//               right: 30,
//               bottom: 30,
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 CircleAvatar(
//                   backgroundColor: Colors.white,
//                   radius: 30,
//                   child: Icon(
//                     Icons.list,
//                     size: 30,
//                     color: Colors.lightBlueAccent,
//                   ),
//                 ),
//                 SizedBox(height: 10),
//                 Text(
//                   'Todoey',
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 50,
//                     fontWeight: FontWeight.w700,
//                   ),
//                 ),
//                 Text(
//                   '12 Tasks',
//                   style: TextStyle(color: Colors.white, fontSize: 18),
//                 ),
//               ],
//             ),
//           ),
//           Expanded(
//             child: Container(
//               padding: EdgeInsets.symmetric(horizontal: 20),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.only(
//                   topLeft: Radius.circular(20),
//                   topRight: Radius.circular(20),
//                 ),
//               ),

//               child: TaskList(_addedTask),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
