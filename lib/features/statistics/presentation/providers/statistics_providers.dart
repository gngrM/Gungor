// Statistics providers - summary data and top player lists
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/database_provider.dart';
import '../../domain/stat_summary_model.dart';

/// Fetches overall statistics summary
final statisticsSummaryProvider = FutureProvider<StatSummaryModel>((ref) async {
  return ref.watch(statisticsRepositoryProvider).getSummary();
});
