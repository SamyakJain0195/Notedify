import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:notedify/Controllers/NoteModel.dart';
import 'package:get_storage/get_storage.dart';


class NoteAppController extends GetxController {
  RxList<NoteModel> NoteList = <NoteModel>[].obs;

  final GetStorage box = GetStorage();
  final localStorageName = "NOTES_LIST";

  TextEditingController titleController = TextEditingController();
  TextEditingController contentController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    getNotesFromStorage();
  }

  void addNotes() {
    final newNote = NoteModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: titleController.text,
      content: contentController.text,
      createdAt: DateTime.now().toString(),
    );

    NoteList.add(newNote);

    box.write(localStorageName, NoteList.map((f) => f.toJson()).toList());
    titleController.clear();
    contentController.clear();
  }

  void getNotesFromStorage() {
    final storedNotes = box.read(localStorageName);

    if (storedNotes != null) {
      NoteList.value = List<Map<String, dynamic>>.from(
        storedNotes,
      ).map((e) => NoteModel.fromJson(e)).toList();
    }
  }
}
