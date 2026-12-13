import 'package:flutter/material.dart';
import 'package:ssw3401_lab2/base/data/app_state.dart';
import 'package:ssw3401_lab2/base/res/styles/app_styles.dart';

/// A form that slides up from the bottom to edit the profile.
class EditProfileSheet extends StatefulWidget {
  const EditProfileSheet({super.key});

  @override
  State<EditProfileSheet> createState() => _EditProfileSheetState();
}

class _EditProfileSheetState extends State<EditProfileSheet> {
  // The key lets us ask the whole form to check itself.
  final _formKey = GlobalKey<FormState>();

  // Start each field with the current value.
  late final _name = TextEditingController(text: appState.name);
  late final _email = TextEditingController(text: appState.email);
  late final _home = TextEditingController(text: appState.homeAddress);

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _home.dispose();
    super.dispose();
  }

  void _save() {
    // validate() runs every "validator" below. Stop if one of them fails.
    if (!_formKey.currentState!.validate()) return;

    appState.updateProfile(
      newName: _name.text.trim(),
      newEmail: _email.text.trim(),
      newHome: _home.text.trim(),
    );
    Navigator.pop(context); // close the sheet
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      // viewInsets.bottom = keyboard height, so the keyboard hides nothing.
      padding: EdgeInsets.fromLTRB(
          20, 0, 20, MediaQuery.of(context).viewInsets.bottom + 20),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Edit profile', style: AppStyles.heading),
              const SizedBox(height: 16),
              TextFormField(
                controller: _name,
                decoration: _decoration('Name', Icons.person),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'Please enter your name'
                    : null, // null means "no error"
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                decoration: _decoration('Email', Icons.email),
                validator: (v) => (v == null || !v.contains('@'))
                    ? 'Please enter a valid email'
                    : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _home,
                decoration: _decoration('Home address (optional)', Icons.home),
              ),
              const SizedBox(height: 16),
              FilledButton(onPressed: _save, child: const Text('Save')),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration _decoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      fillColor: AppStyles.bgColor,
    );
  }
}
