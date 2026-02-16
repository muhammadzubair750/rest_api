
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../widgets/custom_textfield.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Signup")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              CustomTextField(controller: nameCtrl, hint: "Name", prefixIcon: Icons.person,),
              const SizedBox(height: 12),
              CustomTextField(controller: emailCtrl, hint: "Email", prefixIcon: Icons.email,),
              const SizedBox(height: 12),
              CustomTextField(controller: passCtrl, hint: "Password", isPassword: true, prefixIcon: Icons.lock,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: (){
                  
                },
                child: const Text("Create Account"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
