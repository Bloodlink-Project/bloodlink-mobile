import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../core/error/exception.dart';
import '../../models/collection_center_model.dart';
import 'collection_center_local_datasource.dart';

class CollectionCenterLocalDatasourceImpl
    implements CollectionCenterLocalDatasource {
  final String CACHED_COLLECTION_CENTER = 'CACHED_COLLECTION_CENTER';

  final SharedPreferences sharedPreferences;

  const CollectionCenterLocalDatasourceImpl({required this.sharedPreferences});

  @override
  Future<void> clear() async {
    await sharedPreferences.clear();
  }

  @override
  Future<List<CollectionCenterModel>> get() async {
    final jsonString = sharedPreferences.getString(CACHED_COLLECTION_CENTER);
    if (jsonString != null) {
      return json
          .decode(jsonString)
          .map<CollectionCenterModel>(
              (json) => CollectionCenterModel.fromJson(json))
          .toList();
    } else {
      throw CacheException(message: 'No collection_center found in cache');
    }
  }

  @override
  Future<void> cache(List<CollectionCenterModel> collection_center) async {
    await sharedPreferences.setString(
      CACHED_COLLECTION_CENTER,
      json.encode(collection_center.map((t) => t.toJson()).toList()),
    );
  }
}
