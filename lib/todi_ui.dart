import 'package:curd_opration/TodoController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class TodoUi extends StatelessWidget {
  TodoUi({super.key});

  @override
  Widget build(BuildContext context) {
    Todocontroller todocontroller = Get.put(Todocontroller());
    return Scaffold(
        backgroundColor: const Color(0xFFE8D9FF), // Light purple background
        body: SafeArea(
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 20),
              color: const Color(0xFF7B1FA2), // Purple
              child: const Center(
                child: Text(
                  "FIREBASE CRUD OPERATIONS",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // TextField + Button Row
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: todocontroller.title,
                      decoration: InputDecoration(
                        hintText: "ENTER TITLE",
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),

                  // Round Purple Button
                  InkWell(
                    onTap: () {
                      todocontroller.addTodo();
                    },
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: const BoxDecoration(
                        color: Color(0xFF7B1FA2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.check, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "ALL NOTES",
                style: TextStyle(
                  color: Colors.black54,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 10),

            Expanded(
                child: Obx(
              () => Padding(
                padding: const EdgeInsets.all(10),
                child: ListView(
                    children: todocontroller.todolist
                        .map((e) => Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: ListTile(
                                tileColor: Colors.white,
                                onTap: () {},
                                title: Text(e.title!),
                                trailing: SizedBox(
                                  width: 100,
                                  child: Row(
                                    children: [
                                      IconButton(
                                        onPressed: () { todocontroller.deleteTodo(e.id!);
                                        },
                                        icon: const Icon(Icons.delete, color: Colors.black87),
                                      ),
                                      IconButton( onPressed: () { todocontroller.updatedtitle.text = e.title!;
                                          Get.defaultDialog( 
                                            title: "Updated Todo",
                                              content: Container(
                                                height: 100,
                                                color: Colors.white,
                                                child: Row(
                                                  children: [
                                                    Expanded(
                                                      child: TextField(
                                                        controller:todocontroller .updatedtitle,
                                                        decoration: InputDecoration(
                                                          hintText: "ENTER TITLE",
                                                          filled: true,
                                                          fillColor:Colors.white,
                                                          border: OutlineInputBorder(  borderRadius: BorderRadius
                                                                    .circular(8),
                                                          ),
                                                        ),
                                                      ),
                                                    ),

                                                    const SizedBox(width: 10),

                                                    // Round Purple Button
                                                    InkWell(
                                                      onTap: () {
                                                        todocontroller  .updateTodo(e);
                                                      },
                                                      child: Container(
                                                        padding: const EdgeInsets.all(12),
                                                        decoration:  const BoxDecoration(
                                                          color: Color(0xFF7B1FA2),
                                                          shape: BoxShape.circle,
                                                        ),
                                                        child: const Icon(
                                                            Icons.check,
                                                            color: Colors.white),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ));
                                        },
                                        icon: const Icon(Icons.edit,
                                            color: Colors.black87),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ))
                        .toList()),
              ),
            ))
          ]),
        ));
  }
}
