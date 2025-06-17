import '../../models/collection_center_model.dart';

abstract class CollectionCenterLocalDatasource {
  Future<void> clear();
  Future<List<CollectionCenterModel>> get();
  Future<void> cache(List<CollectionCenterModel> cc);
}
