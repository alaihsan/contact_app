import 'package:flutter/material.dart';
import '../models/contact_model.dart';

class ContactProvider with ChangeNotifier {
  // 1. Mock Data Awal (Data Dummy agar list tidak kosong saat pertama run)
  List<Contact> _contacts = [
    Contact(id: '1', firstName: 'Andi', lastName: 'Saputra', phone: '08123456789', company: 'Telkom'),
    Contact(id: '2', firstName: 'Budi', lastName: 'Santoso', phone: '08198765432'),
    Contact(id: '3', firstName: 'Citra', lastName: 'Lestari', phone: '08561234567'),
    Contact(id: '4', firstName: 'Diana', lastName: 'Putri', phone: '08133344455'),
    Contact(id: '5', firstName: 'Eko', lastName: 'Prabowo', phone: '08122233344'),
  ];

  // Variable untuk menyimpan query pencarian
  String _searchQuery = '';

  // 2. Getter Contacts (Mengambil data yang sudah di-filter dan di-sort)
  List<Contact> get contacts {
    List<Contact> filteredList = _contacts;
    
    // Logika Search: Filter jika ada query
    if (_searchQuery.isNotEmpty) {
      filteredList = _contacts.where((contact) {
        return contact.fullName.toLowerCase().contains(_searchQuery.toLowerCase());
      }).toList();
    }

    // Logika Sort: Urutkan Alfabetis (A-Z) berdasarkan First Name
    filteredList.sort((a, b) => a.firstName.compareTo(b.firstName));
    
    return filteredList;
  }

  // 3. Fungsi Search
  void search(String query) {
    _searchQuery = query;
    notifyListeners(); // Memberitahu UI untuk refresh
  }

  // 4. Fungsi Tambah Kontak (Create)
  void addContact(Contact contact) {
    _contacts.add(contact);
    notifyListeners();
  }

  // 5. Fungsi Update Kontak (Edit)
  void updateContact(Contact updatedContact) {
    // Cari index kontak yang ID-nya sama dengan data baru
    final index = _contacts.indexWhere((element) => element.id == updatedContact.id);
    
    if (index != -1) {
      _contacts[index] = updatedContact; // Timpa data lama dengan yang baru
      notifyListeners();
    }
  }

  // 6. Fungsi Hapus Kontak (Delete)
  void deleteContact(String id) {
    _contacts.removeWhere((item) => item.id == id);
    notifyListeners();
  }
}