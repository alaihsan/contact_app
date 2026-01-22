import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import '../models/contact_model.dart';
import '../providers/contact_provider.dart';
import 'form_screen.dart';

class DetailScreen extends StatelessWidget {
  final Contact contact;

  const DetailScreen({super.key, required this.contact});

  @override
  Widget build(BuildContext context) {
    return Consumer<ContactProvider>(
      builder: (context, provider, child) {
        // Cari kontak terbaru agar data selalu fresh
        final currentContact = provider.contacts.firstWhere(
          (c) => c.id == contact.id,
          orElse: () => contact,
        );

        return Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            leading: const BackButton(color: Colors.blue),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => FormScreen(contact: currentContact),
                    ),
                  );
                },
                child: const Text("Edit", style: TextStyle(color: Colors.blue, fontSize: 17)),
              )
            ],
          ),
          body: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 10),
                // 1. Foto Profil Besar & Nama
                Container(
                  width: 90,
                  height: 90,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFFE0E0E0), Color(0xFFBDBDBD)],
                    ),
                  ),
                  child: currentContact.photoBytes != null
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(45),
                          child: Image.memory(
                            Uint8List.fromList(currentContact.photoBytes!),
                            fit: BoxFit.cover,
                          ),
                        )
                      : (currentContact.photoPath != null && !kIsWeb)
                          ? ClipRRect(
                              borderRadius: BorderRadius.circular(45),
                              child: Image.file(
                                File(currentContact.photoPath!),
                                fit: BoxFit.cover,
                              ),
                            )
                          : Center(
                              child: Text(
                                currentContact.initials,
                                style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.white),
                              ),
                            ),
                ),
                const SizedBox(height: 15),
                Text(
                  currentContact.fullName,
                  style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w500),
                ),
                if (currentContact.company != null && currentContact.company!.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 4.0),
                    child: Text(
                      currentContact.company!,
                      style: const TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  ),

                const SizedBox(height: 25),

                // 2. Action Buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildActionButton(Icons.message, "message"),
                    const SizedBox(width: 20),
                    _buildActionButton(Icons.call, "call"),
                    const SizedBox(width: 20),
                    _buildActionButton(Icons.mail, "mail"),
                  ],
                ),

                const SizedBox(height: 30),

                // 3. List Informasi Detail
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      _buildInfoTile("mobile", currentContact.phone),
                      // PERBAIKAN DI SINI: Menggunakan Spread Operator (...[])
                      if (currentContact.email != null && currentContact.email!.isNotEmpty) ...[
                        const Divider(height: 1, indent: 16),
                        _buildInfoTile("email", currentContact.email!),
                      ]
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // 4. Tombol Delete
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: TextButton(
                    onPressed: () {
                      _showDeleteConfirmation(context, provider, currentContact.id);
                    },
                    child: const Text(
                      "Delete Contact",
                      style: TextStyle(color: Colors.red, fontSize: 16),
                    ),
                  ),
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showDeleteConfirmation(BuildContext context, ContactProvider provider, String id) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Delete Contact?"),
        content: const Text("This action cannot be undone."),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              provider.deleteContact(id);
              Navigator.pop(ctx);
              Navigator.pop(context);
            },
            child: const Text("Delete", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String label) {
    return Column(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Colors.blue,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: Colors.white),
        ),
        const SizedBox(height: 5),
        Text(label, style: const TextStyle(fontSize: 11, color: Colors.blue)),
      ],
    );
  }

  Widget _buildInfoTile(String label, String value) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 60,
            child: Text(label, style: const TextStyle(fontSize: 14, color: Colors.black54)),
          ),
          Expanded(
            child: Text(value, style: const TextStyle(fontSize: 16, color: Colors.blue)),
          ),
        ],
      ),
    );
  }
}