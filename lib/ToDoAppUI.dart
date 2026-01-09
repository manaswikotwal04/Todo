import 'package:advance_to_do/Model.dart';
import 'package:advance_to_do/Sqflitehelper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'dart:developer';

class ToDoAppUI extends StatefulWidget {
  const ToDoAppUI({super.key});

  @override
  State<ToDoAppUI> createState() => _ToDoAppUIState();
}

class _ToDoAppUIState extends State<ToDoAppUI> {
  TextEditingController _Titlecontroller = new TextEditingController();
  TextEditingController _descController = new TextEditingController();
  TextEditingController _dateController = new TextEditingController();
  // List<ToDoModel> todocards = [
  //   ToDoModel(title: "Flutter", Desc: "SQFlie", date: "26/03"),
  //   ToDoModel(title: "Java", Desc: "Javafx,JDBC", date: "20/03"),
  //   ToDoModel(title: "Python", Desc: "Django", date: "21/03"),
  // ];
  List<ToDoModel> todoCards = [];

  @override
  void initState() {
    super.initState();
    getData();

  }

  void getData() async {
    List<Map> cardList = await Sqflitehelper().getTodoData();
    log("Card List: $cardList");
    for(var element in cardList) {
      todoCards.add(
        ToDoModel(

          title: element['title'],
          description: element['description'],
          date: element['date'],
          id: element['id']

        ),
      );
    }

    setState(() {});
    
  }

  void clearcontroller() {
    _Titlecontroller.clear();
    _dateController.clear();
    _descController.clear();
  }

   void submit(bool doEdit, [ToDoModel? obj]) {
    if (_Titlecontroller.text.isNotEmpty &&
        _descController.text.isNotEmpty &&
        _dateController.text.isNotEmpty) {
      if (doEdit) {
        obj!.title = _Titlecontroller.text;
        obj.description = _descController.text;
        obj.date = _dateController.text;

        Map<String, dynamic> updateDataMap = {

          'title': obj.title,
          'description': obj.description, 
          'date': obj.date,
          'id': obj.id,

        };

        Sqflitehelper().updateTodoData(updateDataMap);

      } else {
        todoCards.add(
          ToDoModel(
            title: _Titlecontroller.text,
            description: _descController.text,
            date: _dateController.text,
          ),
        );

        Map<String, dynamic> dataMap = {

          'title': _Titlecontroller.text,
          'description': _descController.text,
          'date': _dateController.text,
        };

        Sqflitehelper().addTodoData(dataMap);
      }

      clearcontroller();
      Navigator.of(context).pop();
      setState(() {});
    }

  }


  void showBottomSheet(bool doedit, [ToDoModel? obj]) {
    showModalBottomSheet(
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30.0),
          topRight: Radius.circular(30.0),
        ),
      ),
      isDismissible: true,
      context: context,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 10),
              Text(
                "Create To-Do ",
                style: GoogleFonts.quicksand(
                  fontWeight: FontWeight.w600,
                  fontSize: 22,
                ),
              ),
              const SizedBox(height: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Title",
                    style: GoogleFonts.quicksand(
                      color: const Color.fromRGBO(111, 81, 255, 1),
                      fontWeight: FontWeight.w400,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 3),
                  TextField(
                    controller: _Titlecontroller,
                    decoration: InputDecoration(
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(
                          color: Color.fromRGBO(111, 81, 255, 1),
                        ),
                      ),
                      border: OutlineInputBorder(
                        borderSide: const BorderSide(
                          color: Colors.purpleAccent,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "Description",
                    style: GoogleFonts.quicksand(
                      color: const Color.fromRGBO(111, 81, 255, 1),
                      fontWeight: FontWeight.w400,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 3),
                  TextField(
                    controller: _descController,
                    decoration: InputDecoration(
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(
                          color: Color.fromRGBO(111, 81, 255, 1),
                        ),
                      ),
                      border: OutlineInputBorder(
                        borderSide: const BorderSide(
                          color: Colors.purpleAccent,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "Date",
                    style: GoogleFonts.quicksand(
                      color: const Color.fromRGBO(111, 81, 255, 1),
                      fontWeight: FontWeight.w400,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 3),
                  TextField(
                    controller: _dateController,
                    decoration: InputDecoration(
                      suffixIcon: GestureDetector(
                          child: const Icon(Icons.date_range_rounded)),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(
                          color: Color.fromRGBO(111, 81, 255, 1),
                        ),
                      ),
                      border: OutlineInputBorder(
                        borderSide: const BorderSide(
                          color: Colors.purpleAccent,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onTap: () async {
                      DateTime? pickedDate = await showDatePicker(
                          context: context,
                          firstDate: DateTime(2025),
                          lastDate: DateTime(2026));
                      String formatdate =
                          DateFormat.yMMMd().format(pickedDate!);
                      setState(() {
                        _dateController.text = formatdate;
                      });
                    },
                  ),
                  const SizedBox(height: 12),
                  GestureDetector(
                    onTap: () {
                      if (doedit) {
                        submit(doedit, obj);
                      } else {
                        submit(doedit);
                      }
                    },
                    child: Container(
                      height: 50,
                      width: 500,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: const Color.fromRGBO(111, 81, 255, 1),
                      ),
                      child: Center(
                        child: Text(
                          "Submit",
                          style: GoogleFonts.inter(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 20,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(111, 81, 255, 1),
      resizeToAvoidBottomInset: true,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(29, 60, 183, 0),
              child: SizedBox(
                height: 75,
                width: 250,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Good Morning",
                      style: GoogleFonts.quicksand(
                          fontWeight: FontWeight.w400,
                          fontSize: 22,
                          color: Colors.white),
                    ),
                    Text(
                      "Manaswi",
                      style: GoogleFonts.quicksand(
                          fontWeight: FontWeight.w600,
                          fontSize: 30,
                          color: Colors.white),
                    )
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 100),
              child: Container(
                height: 682,
                width: MediaQuery.of(context).size.width,
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(40),
                      topRight: Radius.circular(40)),
                  color: Color.fromRGBO(217, 217, 217, 1),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Padding(
                      padding: EdgeInsets.all(20),
                      child: Text("Create To Do List"),
                    ),
                    Container(
                      height: 620,
                      width: MediaQuery.of(context).size.width,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(40),
                            topRight: Radius.circular(40)),
                      ),
                      child: ListView.builder(
                          itemCount: todoCards.length,
                          itemBuilder: (BuildContext context, int index) {
                            return Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Slidable(
                                    key: ValueKey(index),
                                    endActionPane: ActionPane(
                                        motion: const DrawerMotion(),
                                        extentRatio: 0.25,
                                        children: [
                                          Expanded(
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                GestureDetector(
                                                  onTap: () {
                                                    _Titlecontroller.text =
                                                        todoCards[index].title;
                                                    _descController.text =
                                                        todoCards[index].description;
                                                    _dateController.text =
                                                        todoCards[index].date;
                                                    showBottomSheet(
                                                        true, todoCards[index]);
                                                    setState(() {});
                                                  },
                                                  child: Container(
                                                    height: 35,
                                                    width: 35,
                                                    margin: const EdgeInsets.only(
                                                        bottom: 10),
                                                    decoration:
                                                        const BoxDecoration(
                                                            color:
                                                                Color.fromRGBO(89,
                                                                    57, 241, 1),
                                                            shape:
                                                                BoxShape.circle),
                                                    child: const Icon(
                                                      Icons.edit_outlined,
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                ),
                                                GestureDetector(
                                                  onTap: () {
                                                    todoCards
                                                        .remove(todoCards[index]);
                                                        setState(() {
                                                          
                                                        });
                                                  },
                                                  child: Container(
                                                    height: 35,
                                                    width: 35,
                                                    margin: const EdgeInsets.only(
                                                        bottom: 10),
                                                    decoration:
                                                        const BoxDecoration(
                                                            color:
                                                                Color.fromRGBO(89,
                                                                    57, 241, 1),
                                                            shape:
                                                                BoxShape.circle),
                                                    child: const Icon(
                                                      Icons.delete_outline,
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                )
                                              ],
                                            ),
                                          )
                                        ]),
                                    child: Card(
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadiusGeometry.circular(0)),
                                      child: SizedBox(
                                        child: Column(
                                          children: [
                                            Row(
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: Container(
                                                    height: 50,
                                                    width: 50,
                                                    decoration:
                                                        const BoxDecoration(
                                                            color:
                                                                Color.fromRGBO(
                                                                    212,
                                                                    212,
                                                                    212,
                                                                    1),
                                                            shape:
                                                                BoxShape.circle),
                                                    child: const Icon(
                                                      Icons.image,
                                                      color: Colors.grey,
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(
                                                  width: 24,
                                                ),
                                                Column(
                                                  children: [
                                                    SizedBox(
                                                      height: 15,
                                                      width: 298,
                                                      child: Text(
                                                     todoCards[index].title,
                                                        style: const TextStyle(
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontSize: 12,
                                                        ),
                                                      ),
                                                    ),
                                                    const SizedBox(
                                                      height: 5,
                                                    ),
                                                    SizedBox(
                                                      height: 44,
                                                      width: 298,
                                                      child: Text(
                                                        todoCards[index].description,
                                                        style: const TextStyle(
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontSize: 10,
                                                          color: Color.fromRGBO(
                                                              84, 84, 84, 1),
                                                        ),
                                                      ),
                                                    ),
                                                    const SizedBox(height: 5),
                                                    SizedBox(
                                                      height: 15,
                                                      width: 298,
                                                      child: Text(
                                                        todoCards[index].date,
                                                        style: TextStyle(
                                                            fontSize: 12),
                                                      ),
                                                    ),
                                                    const SizedBox(
                                                      height: 15,
                                                    )
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            );
                          }),
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showBottomSheet(false);
        },
        backgroundColor: const Color.fromRGBO(89, 57, 241, 1),
        child: const Icon(
          Icons.add,
          color: Colors.white,
          size: 50,
        ),
      ),
    );
  }
}
