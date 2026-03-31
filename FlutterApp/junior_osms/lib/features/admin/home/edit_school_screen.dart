import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/admin_provider.dart';
import '../../shared/widgets/loading_overlay.dart';

class EditSchoolScreen extends StatefulWidget {
  const EditSchoolScreen({super.key});

  @override
  State<EditSchoolScreen> createState() => _EditSchoolScreenState();
}

class _EditSchoolScreenState extends State<EditSchoolScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController name;
  late TextEditingController address;
  late TextEditingController phone;
  late TextEditingController email;

  bool isSaving = false;

  @override
  void initState() {
    super.initState();
    final school = context.read<AdminProvider>().schoolInfo;

    name = TextEditingController(text: school?['schoolName']);
    address = TextEditingController(text: school?['address']);
    phone = TextEditingController(text: school?['phone']);
    email = TextEditingController(text: school?['email']);
  }

  Future<void> save() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => isSaving = true);

    final provider = context.read<AdminProvider>();

    await provider.updateSchoolInfo({
      "schoolName": name.text.trim(),
      "address": address.text.trim(),
      "phone": phone.text.trim(),
      "email": email.text.trim(),
    });

    if (!mounted) return;

    setState(() => isSaving = false);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("School info updated successfully")),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit School Info"),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: save,
          )
        ],
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: name,
                    decoration: const InputDecoration(labelText: "School Name"),
                    validator: (v) =>
                        v == null || v.isEmpty ? "Required" : null,
                  ),
                  TextFormField(
                    controller: address,
                    decoration: const InputDecoration(labelText: "Address"),
                  ),
                  TextFormField(
                    controller: phone,
                    decoration: const InputDecoration(labelText: "Phone"),
                  ),
                  TextFormField(
                    controller: email,
                    decoration: const InputDecoration(labelText: "Email"),
                  ),
                ],
              ),
            ),
          ),

          if (isSaving) const LoadingOverlay(),
        ],
      ),
    );
  }
}