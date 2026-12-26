import 'package:hive_flutter/hive_flutter.dart';
import '../models/note.dart';
import 'secure_storage_service.dart';

class HiveService {
  static const String _notesBoxName = 'notes';

  static Future<void> init() async {
    await Hive.initFlutter();
    
    // Register Adapters
    Hive.registerAdapter(NoteAdapter());

    // Setup Secure Storage for Hive
    final encryptionKey = await SecureStorageService.getEncryptionKey();

    // Open Encrypted Box
    await Hive.openBox<Note>(
      _notesBoxName,
      encryptionCipher: HiveAesCipher(encryptionKey),
    );
  }

  static Box<Note> getNotesBox() {
    return Hive.box<Note>(_notesBoxName);
  }

  static Future<void> addNote(Note note) async {
    final box = getNotesBox();
    await box.put(note.id, note);
  }

  static Future<void> updateNote(Note note) async {
    final box = getNotesBox();
    await box.put(note.id, note);
  }

  static Future<void> deleteNote(String id) async {
    final box = getNotesBox();
    await box.delete(id);
  }

  static List<Note> getAllNotes() {
    return getNotesBox().values.toList();
  }
}