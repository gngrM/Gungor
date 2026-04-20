// Share providers - provides ShareService instance
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/share_service.dart';

/// Singleton share service provider
final shareServiceProvider = Provider<ShareService>((ref) {
  return ShareService();
});
