import 'user_model.dart';

void main() {
  print('========================================');
  print('       TUGAS #2 MOBILE DEVELOPER');
  print('       JSON SERIALIZATION DART');
  print('========================================');

  // ==================================================
  // 1. DATA JSON DARI API
  // ==================================================
  // Beberapa data sengaja tidak diberikan untuk
  // menguji Null Safety dan nilai default (??).
  Map<String, dynamic> jsonResponse = {
    'name': 'Topan',
    'age': 20,
    // 'id' tidak diberikan
    // 'email' tidak diberikan
    // 'isActive' tidak diberikan
  };

  print('\n--- DATA JSON DARI API ---');
  print(jsonResponse);

  // ==================================================
  // 2. DESERIALIZATION
  // JSON -> OBJECT UserModel
  // ==================================================
  UserModel user = UserModel.fromJson(jsonResponse);

  print('\n--- HASIL FROM JSON ---');
  print('ID       : ${user.id}');
  print('Nama     : ${user.name}');
  print('Email    : ${user.email}');
  print('Umur     : ${user.age}');
  print('Aktif    : ${user.isActive}');

  // ==================================================
  // 3. SERIALIZATION
  // OBJECT UserModel -> JSON
  // ==================================================
  Map<String, dynamic> jsonResult = user.toJson();

  print('\n--- HASIL TO JSON ---');
  print(jsonResult);

  // ==================================================
  // 4. PENGUJIAN DENGAN DATA LENGKAP
  // ==================================================
  Map<String, dynamic> jsonLengkap = {
    'id': 'USR001',
    'name': 'Topan',
    'email': 'topan@gmail.com',
    'age': 20,
    'isActive': true,
  };

  UserModel userLengkap = UserModel.fromJson(jsonLengkap);

  print('\n--- DATA JSON LENGKAP ---');
  print('ID       : ${userLengkap.id}');
  print('Nama     : ${userLengkap.name}');
  print('Email    : ${userLengkap.email}');
  print('Umur     : ${userLengkap.age}');
  print('Aktif    : ${userLengkap.isActive}');

  // ==================================================
  // 5. HASIL SERIALIZATION DATA LENGKAP
  // ==================================================
  print('\n--- TO JSON DATA LENGKAP ---');
  print(userLengkap.toJson());

  print('\n========================================');
  print('          PENGUJIAN SELESAI');
  print('========================================');
}