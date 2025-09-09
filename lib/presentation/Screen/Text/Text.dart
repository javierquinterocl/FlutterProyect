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
  String? _musica;
  bool _favorito = false;
  void Send(){
    print(_nameController.text);
    print(_musica);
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
              decoration: const InputDecoration(labelText: "Digite su nombre", icon: Icon(Icons.person)), 
            ),
            const SizedBox(height: 10.0),
            SwitchListTile(value: _favorito, onChanged:(val) => setState(() {
              _favorito= val;
            }), title: const Text("Favorito"),), 
            const SizedBox(height: 10.0),
            DropdownButtonFormField<String>(
            value: _musica,
            decoration: const InputDecoration(
              labelText: "Seleccione su genero musical",
              icon: Icon(Icons.music_note)
            ),
            items: [
              DropdownMenuItem(
                value: "Rock",
                child: Text("Rock"),),
              DropdownMenuItem(
                value: "Pop",
                child: Text("Pop"),),
              DropdownMenuItem(
                value: "Jazz",
                child: Text("Jazz"),  )
            ],
            onChanged: (value){
              setState(() {
                _musica = value;
              });

            } ,),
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