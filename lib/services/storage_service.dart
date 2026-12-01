import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:uuid/uuid.dart';

class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final _uuid = const Uuid();

  Future<String> uploadFile({
    required File file,
    required String folder,
    void Function(double progress)? onProgress,
  }) async {
    final ext = file.path.split('.').last;
    final ref = _storage.ref().child('$folder/${_uuid.v4()}.$ext');
    final task = ref.putFile(file);

    task.snapshotEvents.listen((event) {
      if (event.totalBytes > 0 && onProgress != null) {
        onProgress(event.bytesTransferred / event.totalBytes);
      }
    });

    final snapshot = await task;
    return await snapshot.ref.getDownloadURL();
  }
}
