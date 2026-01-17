import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../models/contact_model.dart';
import '../providers/contact_provider.dart';

class FormScreen extends StatefulWidget {
  final Contact? contact; // Jika null = Mode Tambah, Jika ada = Mode Edit

  const FormScreen({super.key, this.contact});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();
  
  // Controllers
  late TextEditingController _firstNameController;
  late TextEditingController _lastNameController;
  late TextEditingController _phoneController;
  late TextEditingController _emailController;
  late TextEditingController _companyController;

  @override
  void initState() {
    super.initState();
    // Isi field jika sedang mode Edit
    _firstNameController = TextEditingController(text: widget.contact?.firstName ?? '');
    _lastNameController = TextEditingController(text: widget.contact?.lastName ?? '');
    _phoneController = TextEditingController(text: widget.contact?.phone ?? '');
    _emailController = TextEditingController(text: widget.contact?.email ?? '');
    _companyController = TextEditingController(text: widget.contact?.company ?? '');
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _companyController.dispose();
    super.dispose();
  }

  void _saveContact() {
    if (_formKey.currentState!.validate()) {
      final provider = Provider.of<ContactProvider>(context, listen: false);
      
      if (widget.contact == null) {
        // Mode Tambah Baru
        final newContact = Contact(
          id: const Uuid().v4(), // Generate ID unik
          firstName: _firstNameController.text,
          lastName: _lastNameController.text,
          phone: _phoneController.text,
          email: _emailController.text,
          company: _companyController.text,
        );
        provider.addContact(newContact);
      } else {
        // Mode Edit
        final updatedContact = Contact(
          id: widget.contact!.id, // Pakai ID lama
          firstName: _firstNameController.text,
          lastName: _lastNameController.text,
          phone: _phoneController.text,
          email: _emailController.text,
          company: _companyController.text,
        );
        provider.updateContact(updatedContact);
      }
      
      Navigator.pop(context); // Kembali ke halaman sebelumnya
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.contact != null;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Cancel", style: TextStyle(color: Colors.blue)),
        ),
        leadingWidth: 80,
        title: Text(
          isEditing ? "Edit Contact" : "New Contact",
          style: const TextStyle(color: Colors.black, fontSize: 17, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: _saveContact,
            child: const Text("Done", style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            // Icon Foto (Placeholder)
            Center(
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    isEditing ? widget.contact!.initials : "Add\nPhoto",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.blue, 
                      fontSize: isEditing ? 30 : 14,
                      fontWeight: FontWeight.bold
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),

            // Form Fields
            _buildTextField("First Name", _firstNameController, isRequired: true),
            _buildTextField("Last Name", _lastNameController, isRequired: true),
            _buildTextField("Company", _companyController),
            
            const SizedBox(height: 20),
            
            _buildTextField("add phone", _phoneController, isPhone: true, isRequired: true),
            _buildTextField("add email", _emailController, isEmail: true),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String hint, TextEditingController controller, {bool isPhone = false, bool isEmail = false, bool isRequired = false}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      child: TextFormField(
        controller: controller,
        keyboardType: isPhone ? TextInputType.phone : (isEmail ? TextInputType.emailAddress : TextInputType.text),
        decoration: InputDecoration(
          labelText: hint, // Menggunakan label agar terlihat rapi saat diisi
          filled: true,
          fillColor: Colors.white,
          enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.grey.shade300)),
          focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Colors.blue)),
          contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
        ),
        validator: (value) {
          if (isRequired && (value == null || value.isEmpty)) {
            return '$hint cannot be empty';
          }
          return null;
        },
      ),
    );
  }
}