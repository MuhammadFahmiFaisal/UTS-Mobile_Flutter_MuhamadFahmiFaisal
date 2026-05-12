import 'package:flutter/material.dart';
import '../models/user_model.dart';

class ProfileProvider extends ChangeNotifier {
  // Inisialisasi data profil bawaan dengan identitas mahasiswa (Muhammad Fahmi Faisal)
  UserModel _user = UserModel(
    name: 'Muhammad Fahmi Faisal',
    email: '2306061@itg.ac.id',
    phone: '089517374961',
    konsentrasi: 'Rekayasa Perangkat Lunak',
    nim: '2306061',
  );

  UserModel get user => _user;

  // CREATE / UPDATE - Mengupdate profil dengan data baru
  void updateProfile({
    required String name,
    required String email,
    required String phone,
    required String konsentrasi,
    required String nim,
  }) {
    _user = _user.copyWith(
      name: name,
      email: email,
      phone: phone,
      konsentrasi: konsentrasi,
      nim: nim,
    );
    notifyListeners();
  }

  // DELETE / RESET - Menyetel ulang atau mengosongkan data profil untuk simulasi CRUD
  void resetProfile() {
    _user = UserModel(
      name: 'Default User',
      email: 'user@itg.ac.id',
      phone: '08xxxxxxxxxx',
      konsentrasi: 'Belum Memilih',
      nim: '0000000',
    );
    notifyListeners();
  }
}
