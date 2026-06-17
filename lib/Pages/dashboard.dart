import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:notedify/Controllers/NoteAppController.dart';
import 'addNotePage.dart';

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    NoteAppController ctrl = Get.put(NoteAppController());
    return Scaffold(
      backgroundColor: Colors.amber.shade100,
      appBar: AppBar(
        title: Text("Notes App"),
        centerTitle: true,
        backgroundColor: Colors.amber,
        actions: [Icon(Icons.home), SizedBox(width: 10,), Icon(Icons.search)],
        leading: CircleAvatar(child: Icon(Icons.person)),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.amber.shade300,
        onPressed: () {
          Get.to(Addnotepage());
        },
        child: Icon(
          Icons.add,
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Obx(
          () => GridView.builder(
            itemCount: ctrl.NoteList.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemBuilder: (context, index) {
              return Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.white,
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Icon(Icons.bookmark, color: Colors.amber.shade300),
                        SizedBox(width: 10),
                        Flexible(child: Text(ctrl.NoteList[index].title ?? "No title", maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: Colors.amber.shade600),)),
                      ],
                    ),
                    SizedBox(height: 10),
                    Flexible(child: Text(ctrl.NoteList[index].content ?? "No content",maxLines: 5, style: TextStyle(overflow: TextOverflow.ellipsis, fontSize: 15),)),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
