import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../core/error/exception.dart';
import '../../models/transfusion_model.dart';
import 'transfusion_local_datasource.dart';

class TransfusionLocalDatasourceImpl implements TransfusionLocalDatasource {
  final String CACHED_TRANSFUSION = 'CACHED_TRANSFUSION';

  final SharedPreferences sharedPreferences;

  const TransfusionLocalDatasourceImpl({required this.sharedPreferences});

  @override
  Future<void> clear() async {
    await sharedPreferences.clear();
  }

  @override
  Future<List<TransfusionModel>> get() async {
    final jsonString = sharedPreferences.getString(CACHED_TRANSFUSION);
    if (jsonString != null) {
      return json
          .decode(jsonString)
          .map<TransfusionModel>((json) => TransfusionModel.fromJson(json))
          .toList();
    } else {
      throw CacheException(message: 'No transfusion found in cache');
    }
  }

  @override
  Future<void> cache(List<TransfusionModel> transfusion) async {
    await sharedPreferences.setString(
      CACHED_TRANSFUSION,
      json.encode(transfusion.map((t) => t.toJson()).toList()),
    );
  }
}
