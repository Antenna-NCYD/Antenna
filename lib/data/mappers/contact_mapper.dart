import '../../domain/models/contact.dart';
import '../service/database/app_database.dart';

extension ContactRowMapper on ContactRow {
  Contact toDomain() {
    return Contact(
      peerId: peerId,
      displayName: displayName,
    );
  }
}