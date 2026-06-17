import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:notedify/Controllers/NoteAppController.dart';

class Addnotepage extends StatelessWidget {
  Addnotepage({super.key});

  final NoteAppController controller = Get.find<NoteAppController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("NEW NOTE", style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            onPressed: () {
              controller.addNotes();
              Get.back();
            },
            icon: Icon(Icons.check),
          ),
        ],
        backgroundColor: Colors.amber,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: TextField(
                      controller: controller.titleController,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        prefixIcon: Icon(Icons.title),
                        hintText: "Enter title",
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Row(
              spacing: 10,
              children: [
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.all(10),
                    child: SizedBox(
                      height: 300,
                      child: TextField(
                        controller: controller.contentController,
                        maxLines: 10,
                        decoration: InputDecoration(
                          hintText: "Enter the description of the note.",
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
