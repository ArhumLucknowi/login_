import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/admin_provider.dart';
import '../../shared/widgets/custom_text_field.dart';
import '../../shared/widgets/custom_button.dart';

class RegisterStudentScreen extends StatefulWidget {
  const RegisterStudentScreen({super.key});

  @override
  State<RegisterStudentScreen> createState() => _RegisterStudentScreenState();
}

class _RegisterStudentScreenState extends State<RegisterStudentScreen> {
  final formKey = GlobalKey<FormState>();

  final name = TextEditingController();
  final parentId = TextEditingController();

  DateTime? dob;
  String gender = "Male";
  String className = "Nursery";
  String section = "A";

  Future<void> pickDate() async {
    final picked = await showDatePicker(
      context: context,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
      initialDate: DateTime.now(),
    );

    if (picked != null) setState(() => dob = picked);
  }

  Future<void> submit() async {
    if (!formKey.currentState!.validate() || dob == null) return;

    final provider = context.read<AdminProvider>();

    final id = await provider.registerStudent({
      "fullName": name.text,
      "dob": dob!.toIso8601String(),
      "gender": gender,
      "className": className,
      "section": section,
      "parentId": parentId.text
    });

    if (id != null) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(content: Text("Student ID: $id")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AdminProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text("Register Student")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              CustomTextField(label:"Name",hint:"",prefixIcon:Icons.person,controller:name),

              ListTile(
                title: Text(dob==null?"Select DOB":dob.toString()),
                trailing: const Icon(Icons.calendar_today),
                onTap: pickDate,
              ),

              DropdownButtonFormField(
                value: gender,
                items: ["Male","Female"]
                    .map((e)=>DropdownMenuItem(value:e,child:Text(e))).toList(),
                onChanged: (v)=>gender=v!,
              ),

              DropdownButtonFormField(
                value: className,
                items: ["Nursery","LKG","UKG","Playgroup"]
                    .map((e)=>DropdownMenuItem(value:e,child:Text(e))).toList(),
                onChanged: (v)=>className=v!,
              ),

              DropdownButtonFormField(
                value: section,
                items: ["A","B","C"]
                    .map((e)=>DropdownMenuItem(value:e,child:Text(e))).toList(),
                onChanged: (v)=>section=v!,
              ),

              CustomTextField(label:"Parent ID",hint:"optional",prefixIcon:Icons.badge,controller:parentId),

              const SizedBox(height:20),

              CustomButton(
                label:"Register Student",
                onPressed:submit,
                isLoading:provider.isLoading,
                color:Colors.purple,
              )
            ],
          ),
        ),
      ),
    );
  }
}