import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../providers/admin_provider.dart';
import '../../shared/widgets/custom_text_field.dart';
import '../../shared/widgets/custom_button.dart';
import '../../../core/theme/app_colors.dart';

class CreateTeacherScreen extends StatefulWidget {
  const CreateTeacherScreen({super.key});

  @override
  State<CreateTeacherScreen> createState() => _CreateTeacherScreenState();
}

class _CreateTeacherScreenState extends State<CreateTeacherScreen> {
  final formKey = GlobalKey<FormState>();

  final name = TextEditingController();
  final email = TextEditingController();
  final phone = TextEditingController();
  final password = TextEditingController();

  String className = "Nursery";
  String section = "A";
  bool obscure = true;

  Future<void> submit() async {
    if (!formKey.currentState!.validate()) return;

    final provider = context.read<AdminProvider>();

    final id = await provider.createTeacher({
      "fullName": name.text,
      "email": email.text,
      "phone": phone.text,
      "password": password.text,
      "className": className,
      "section": section
    });

    if (!mounted) return;

    if (id != null) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: Text("Teacher Created",
              style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text("Share this ID with the teacher:"),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(id,
                    style: GoogleFonts.poppins(
                        fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Clipboard.setData(ClipboardData(text: id));
              },
              child: const Text("Copy ID"),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: const Text("Done"),
            )
          ],
        ),
      );
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Failed")));
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AdminProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text("Add New Teacher")),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: formKey,
            child: Column(
              children: [
                CustomTextField(
                  label: "Full Name",
                  hint: "Enter name",
                  prefixIcon: Icons.person,
                  controller: name,
                  validator: (v) => v!.isEmpty ? "Required" : null,
                ),
                const SizedBox(height: 12),

                CustomTextField(
                  label: "Email",
                  hint: "Enter email",
                  prefixIcon: Icons.email,
                  controller: email,
                  validator: (v) =>
                      v!.contains("@") ? null : "Invalid email",
                ),
                const SizedBox(height: 12),

                CustomTextField(
                  label: "Phone",
                  hint: "Enter phone",
                  prefixIcon: Icons.phone,
                  controller: phone,
                  validator: (v) =>
                      v!.length >= 10 ? null : "Invalid phone",
                ),
                const SizedBox(height: 12),

                CustomTextField(
                  label: "Password",
                  hint: "Enter password",
                  prefixIcon: Icons.lock,
                  controller: password,
                  obscureText: obscure,
                  onToggle: () => setState(() => obscure = !obscure),
                  validator: (v) =>
                      v!.length >= 8 ? null : "Min 8 chars",
                ),

                const SizedBox(height: 12),

                DropdownButtonFormField(
                  value: className,
                  items: ["Nursery","LKG","UKG","Playgroup"]
                      .map((e)=>DropdownMenuItem(value:e,child:Text(e))).toList(),
                  onChanged: (v)=>setState(()=>className=v!),
                  decoration: const InputDecoration(labelText: "Class"),
                ),

                DropdownButtonFormField(
                  value: section,
                  items: ["A","B","C"]
                      .map((e)=>DropdownMenuItem(value:e,child:Text(e))).toList(),
                  onChanged: (v)=>setState(()=>section=v!),
                  decoration: const InputDecoration(labelText: "Section"),
                ),

                const SizedBox(height: 20),

                CustomButton(
                  label: "Create Teacher",
                  onPressed: submit,
                  isLoading: provider.isLoading,
                  color: AppColors.primary,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}