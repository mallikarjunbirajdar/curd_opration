import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:curd_opration/todomodel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';

class Todocontroller extends GetxController {
  final TextEditingController title = TextEditingController();
  final TextEditingController updatedtitle = TextEditingController();
  final uId = Uuid();
  final db = FirebaseFirestore.instance;
  RxList<Todomodel> todolist = RxList<Todomodel>();

  void onInit() {
    super.onInit();
    getTodo();
  }

  // Future<void> addTodo() async {
  //   await db.collection('todos').add({
  //     'title': title.text,
  //     'createdAt': Timestamp.now(),
  //   });
  // }

  Future<void> addTodo() async {
    String id = uId.v4();
    var newtodo = Todomodel(
      id: id,
      title: title.text,
    );

    await db.collection("todo").doc(id).set(newtodo.toJson());
    title.clear();
    getTodo();
    print("Todo add to databse");
  }

  Future<void> getTodo() async {
    todolist.clear();
    await db.collection("todo").get().then((allTodo) {
      for (var todo in allTodo.docs) {
        todolist.add(Todomodel.fromJson(todo.data()));
      }
    });
  }

  Future<void> deleteTodo(String id) async {
    await db.collection("todo").doc(id).delete();
    print("todo deleted");
    getTodo();
  }

  Future<void> updateTodo(Todomodel todo) async {
    var updatedTodo = Todomodel(id: todo.id, title: updatedtitle.text);

    await db.collection("todo").doc(todo.id).set(updatedTodo.toJson());
    getTodo();
    Get.back();
    print("todo updated");
  }
}
