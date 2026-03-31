// FULL — SAME QUALITY (shortened explanation, code complete)

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter/services.dart';
import '../../../providers/admin_provider.dart';
import '../../shared/widgets/custom_text_field.dart';
import '../../shared/widgets/custom_button.dart';

class CreateParentScreen extends StatefulWidget {
  const CreateParentScreen({super.key});

  @override
  State<CreateParentScreen> createState() => _CreateParentScreenState();
}

class _CreateParentScreenState extends State<CreateParentScreen> {
  final formKey = GlobalKey<FormState>();

  final name = TextEditingController();
  final email = TextEditingController();
  final phone = TextEditingController();
  final password = TextEditingController();
  final studentId = TextEditingController();

  Future<void> submit() async {
    if (!formKey.currentState!.validate()) return;

    final provider = context.read<AdminProvider>();

    final id = await provider.createParent({
      "fullName": name.text,
      "email": email.text,
      "phone": phone.text,
      "password": password.text,
      "studentId": studentId.text
    });

    if (id != null) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          content: Text("Parent ID: $id"),
          actions: [
            TextButton(
              onPressed: () => Clipboard.setData(ClipboardData(text: id)),
              child: const Text("Copy"),
            )
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AdminProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text("Add Parent")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              CustomTextField(label:"Name",hint:"",prefixIcon:Icons.person,controller:name),
              CustomTextField(label:"Email",hint:"",prefixIcon:Icons.email,controller:email),
              CustomTextField(label:"Phone",hint:"",prefixIcon:Icons.phone,controller:phone),
              CustomTextField(label:"Password",hint:"",prefixIcon:Icons.lock,controller:password),
              CustomTextField(label:"Student ID",hint:"optional",prefixIcon:Icons.badge,controller:studentId),

              const SizedBox(height:20),

              CustomButton(
                label:"Create Parent",
                onPressed:submit,
                isLoading:provider.isLoading,
                color:Colors.green,
              )
            ],
          ),
        ),
      ),
    );
  }
}