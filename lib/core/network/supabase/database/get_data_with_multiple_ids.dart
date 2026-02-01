import 'dart:developer';
import 'package:dive_admin/core/di/dependancy_injection.dart';
import 'package:dive_admin/core/error/supabase_exceptions.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<List<Map<String, dynamic>>> getDataWithMultipleIds({
  required String tableName,
  required List<String> ids,
  String? primaryKey,
}) async {
  final supabase = getIt<SupabaseClient>();
  try {
    final response = await supabase
        .from(tableName)
        .select('*')
        .inFilter(primaryKey ?? 'id', ids);

    return response;
  } catch (e) {
    log(e.toString());
    throw SupabaseExceptions(errorMessage: '❌ Error while fetching data: $e');
  }
}
