import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/contact_provider.dart';
import '../models/contact_model.dart';
import 'form_screen.dart';
import 'detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final contactProvider = Provider.of<ContactProvider>(context);
    final contacts = contactProvider.contacts;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Kontak", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.add, color: Colors.blue),
            onPressed: () {
              // Navigasi ke FormScreen Mode Tambah (contact = null)
              Navigator.push(
                context, 
                MaterialPageRoute(builder: (_) => const FormScreen())
              );
            },
          )
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Cari",
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                filled: true,
                fillColor: Colors.grey[200],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
              ),
              onChanged: (value) {
                contactProvider.search(value);
              },
            ),
          ),
          
          // List Kontak
          Expanded(
            child: contacts.isEmpty
                ? const Center(child: Text("Tidak ada kontak"))
                : ListView.builder(
                    itemCount: contacts.length,
                    itemBuilder: (context, index) {
                      final contact = contacts[index];
                      return _buildContactTile(context, contact);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactTile(BuildContext context, Contact contact) {
    return Column(
      children: [
        ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          leading: CircleAvatar(
            backgroundColor: Colors.grey[300],
            child: Text(
              contact.initials,
              style: const TextStyle(
                color: Colors.black, 
                fontWeight: FontWeight.bold
              ),
            ),
          ),
          title: Text(
            contact.fullName,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 17),
          ),
          onTap: () {
            // Navigasi ke DetailScreen
            Navigator.push(
              context, 
              MaterialPageRoute(builder: (_) => DetailScreen(contact: contact))
            );
          },
        ),
        const Divider(height: 1, indent: 70, color: Colors.black12),
      ],
    );
  }
}