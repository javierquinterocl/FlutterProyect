import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class TextScreen extends StatefulWidget {
  const TextScreen({super.key});

  @override
  State<TextScreen> createState() => _TextScreenState();
}

class _TextScreenState extends State<TextScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  void Send(){
    print("Enviado");
  }



  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        margin:const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: Form(
          key: _formKey,
          child: Column(children: [
            TextFormField(
              controller: _nameController ,
            ),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: Send, 
                child: const Text("Enviar")
            ))
            

          ],)
          ),
        
      ),
    );
  }
}