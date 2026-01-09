

// class ToDoModel {
//   int? TodoId;
//   String title;
//   String Desc;
//   String date;
//   ToDoModel(
//       {this.TodoId,
//       required this.title,
//       required this.Desc,
//       required this.date});
//   Map<String, dynamic> todoMap() {
//     return {
//       'TodoId': TodoId,
//       'Title': title,
//       "Desc": Desc,
//       "Date": date,
//     };
//   }

//   String toString() {
//     return '{$TodoId,$title,$Desc,$date}';
//   }
// }
class ToDoModel {

  String title;
  String description;
  String date;
  int id;

  ToDoModel ({

    required this.date,
    required this.description,
    required this.title,
    this.id = 0,

  });

}
