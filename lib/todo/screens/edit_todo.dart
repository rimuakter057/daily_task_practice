import 'package:daily_task/todo/functions/models/todo_model.dart';
import 'package:flutter/material.dart';

class EditTodoScreens extends StatefulWidget {
  const EditTodoScreens({super.key,
   required this.todo,
    required this.onUpdateTodo,});

  final TodoModel todo;
  final Function (int,TodoModel)onUpdateTodo;

  @override
  State<EditTodoScreens> createState() => _EditTodoScreensState();
}

class _EditTodoScreensState extends State<EditTodoScreens> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(title: Text("todo add"),),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(18.0),
          child: Column(
            children: [
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: titleController,
                      decoration: InputDecoration(
                          hintText: "title"
                      ),
                      validator: (value) =>
                      value!.isEmpty
                          ? 'title cannot be blank'
                          : null,

                    ),
                    SizedBox(height: 20,),
                    TextFormField(
                      controller: descriptionController,
                      decoration: InputDecoration(
                          hintText: "description"
                      ),
                      validator: (value) =>
                      value!.isEmpty
                          ? 'description cannot be blank'
                          : null,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20,),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                        widget.onUpdateTodo;
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Processing Data')),
                    );
                  }
                  clear();
                },
                child: const Text('continue'),
              ),

            ],
          ),
        ),
      ),
    );
  }

  void clear() {

    titleController.clear();
    descriptionController.clear();
  }

}

